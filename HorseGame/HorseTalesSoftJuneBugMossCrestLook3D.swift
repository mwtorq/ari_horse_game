import SceneKit
import UIKit

/// Soft HT SoftJuneBugMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJuneBugMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVbjBlooms(on: root)
        addVbjStems(on: root)
        addVbjLeaves(on: root)
        addVbjBees(on: root)
        addVbjDew(on: root)
        addVbjGrass(on: root)
        addVbjButterfly(on: root)
        addVbjStone(on: root)
        addVbjSoil(on: root)
        addVbjCloth(on: root)
        addVbjBase(on: root)
        addVbjShadow(on: root)
        polishSoftJuneBugMossCrestMaterials(on: root)
    }

    private static func addVbjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVbjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbjBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softJuneBugMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVbjStems(on root: SCNNode) {
        if root.childNode(withName: "htVbjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbjStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softJuneBugMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVbjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVbjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbjLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softJuneBugMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVbjBees(on root: SCNNode) {
        if root.childNode(withName: "htVbjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbjBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softJuneBugMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVbjDew(on root: SCNNode) {
        if root.childNode(withName: "htVbjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbjDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softJuneBugMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVbjGrass(on root: SCNNode) {
        if root.childNode(withName: "htVbjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbjGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softJuneBugMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVbjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVbjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbjButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softJuneBugMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVbjStone(on root: SCNNode) {
        if root.childNode(withName: "htVbjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbjStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softJuneBugMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVbjSoil(on root: SCNNode) {
        if root.childNode(withName: "htVbjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbjSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJuneBugMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVbjCloth(on root: SCNNode) {
        if root.childNode(withName: "htVbjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbjCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJuneBugMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVbjBase(on root: SCNNode) {
        if root.childNode(withName: "htVbjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbjBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJuneBugMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVbjShadow(on root: SCNNode) {
        if root.childNode(withName: "htVbjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbjShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJuneBugMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJuneBugMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
