import SceneKit
import UIKit

/// Soft HT SoftEnglishPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEnglishPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBTYBlooms(on: root)
        addBTYStems(on: root)
        addBTYLeaves(on: root)
        addBTYBees(on: root)
        addBTYDew(on: root)
        addBTYGrass(on: root)
        addBTYButterfly(on: root)
        addBTYStone(on: root)
        addBTYSoil(on: root)
        addBTYCloth(on: root)
        addBTYBase(on: root)
        addBTYShadow(on: root)
        polishSoftEnglishPadMossCrestMaterials(on: root)
    }

    private static func addBTYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBTYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softEnglishPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTYStems(on root: SCNNode) {
        if root.childNode(withName: "htBTYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softEnglishPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBTYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softEnglishPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBTYBees(on root: SCNNode) {
        if root.childNode(withName: "htBTYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softEnglishPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTYDew(on root: SCNNode) {
        if root.childNode(withName: "htBTYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softEnglishPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBTYGrass(on root: SCNNode) {
        if root.childNode(withName: "htBTYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softEnglishPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBTYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBTYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softEnglishPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTYStone(on root: SCNNode) {
        if root.childNode(withName: "htBTYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softEnglishPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTYSoil(on root: SCNNode) {
        if root.childNode(withName: "htBTYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEnglishPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTYCloth(on root: SCNNode) {
        if root.childNode(withName: "htBTYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEnglishPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTYBase(on root: SCNNode) {
        if root.childNode(withName: "htBTYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEnglishPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTYShadow(on root: SCNNode) {
        if root.childNode(withName: "htBTYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEnglishPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEnglishPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
