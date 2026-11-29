import SceneKit
import UIKit

/// Soft HT SoftBreastcollarBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreastcollarBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFJIBlooms(on: root)
        addFJIStems(on: root)
        addFJILeaves(on: root)
        addFJIBees(on: root)
        addFJIDew(on: root)
        addFJIGrass(on: root)
        addFJIButterfly(on: root)
        addFJIStone(on: root)
        addFJISoil(on: root)
        addFJICloth(on: root)
        addFJIBase(on: root)
        addFJIShadow(on: root)
        polishSoftBreastcollarBarnMossCrestMaterials(on: root)
    }

    private static func addFJIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFJIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreastcollarBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJIStems(on root: SCNNode) {
        if root.childNode(withName: "htFJIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreastcollarBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJILeaves(on root: SCNNode) {
        if root.childNode(withName: "htFJILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreastcollarBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFJIBees(on root: SCNNode) {
        if root.childNode(withName: "htFJIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreastcollarBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJIDew(on root: SCNNode) {
        if root.childNode(withName: "htFJIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreastcollarBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFJIGrass(on root: SCNNode) {
        if root.childNode(withName: "htFJIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreastcollarBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFJIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFJIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreastcollarBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJIStone(on root: SCNNode) {
        if root.childNode(withName: "htFJIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreastcollarBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJISoil(on root: SCNNode) {
        if root.childNode(withName: "htFJISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBreastcollarBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJICloth(on root: SCNNode) {
        if root.childNode(withName: "htFJICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBreastcollarBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJIBase(on root: SCNNode) {
        if root.childNode(withName: "htFJIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBreastcollarBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJIShadow(on root: SCNNode) {
        if root.childNode(withName: "htFJIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBreastcollarBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreastcollarBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
