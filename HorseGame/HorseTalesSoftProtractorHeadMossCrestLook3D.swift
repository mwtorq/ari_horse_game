import SceneKit
import UIKit

/// Soft HT SoftProtractorHeadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftProtractorHeadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEFIBlooms(on: root)
        addEFIStems(on: root)
        addEFILeaves(on: root)
        addEFIBees(on: root)
        addEFIDew(on: root)
        addEFIGrass(on: root)
        addEFIButterfly(on: root)
        addEFIStone(on: root)
        addEFISoil(on: root)
        addEFICloth(on: root)
        addEFIBase(on: root)
        addEFIShadow(on: root)
        polishSoftProtractorHeadMossCrestMaterials(on: root)
    }

    private static func addEFIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEFIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softProtractorHeadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFIStems(on root: SCNNode) {
        if root.childNode(withName: "htEFIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softProtractorHeadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFILeaves(on root: SCNNode) {
        if root.childNode(withName: "htEFILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softProtractorHeadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEFIBees(on root: SCNNode) {
        if root.childNode(withName: "htEFIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softProtractorHeadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFIDew(on root: SCNNode) {
        if root.childNode(withName: "htEFIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softProtractorHeadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEFIGrass(on root: SCNNode) {
        if root.childNode(withName: "htEFIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softProtractorHeadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEFIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEFIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softProtractorHeadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFIStone(on root: SCNNode) {
        if root.childNode(withName: "htEFIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softProtractorHeadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFISoil(on root: SCNNode) {
        if root.childNode(withName: "htEFISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softProtractorHeadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFICloth(on root: SCNNode) {
        if root.childNode(withName: "htEFICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softProtractorHeadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFIBase(on root: SCNNode) {
        if root.childNode(withName: "htEFIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softProtractorHeadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFIShadow(on root: SCNNode) {
        if root.childNode(withName: "htEFIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softProtractorHeadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftProtractorHeadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
