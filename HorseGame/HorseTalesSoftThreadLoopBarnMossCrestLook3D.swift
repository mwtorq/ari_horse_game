import SceneKit
import UIKit

/// Soft HT SoftThreadLoopBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThreadLoopBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJZPBlooms(on: root)
        addJZPStems(on: root)
        addJZPLeaves(on: root)
        addJZPBees(on: root)
        addJZPDew(on: root)
        addJZPGrass(on: root)
        addJZPButterfly(on: root)
        addJZPStone(on: root)
        addJZPSoil(on: root)
        addJZPCloth(on: root)
        addJZPBase(on: root)
        addJZPShadow(on: root)
        polishSoftThreadLoopBarnMossCrestMaterials(on: root)
    }

    private static func addJZPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJZPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZPBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softThreadLoopBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZPStems(on root: SCNNode) {
        if root.childNode(withName: "htJZPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZPStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softThreadLoopBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJZPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZPLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softThreadLoopBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJZPBees(on root: SCNNode) {
        if root.childNode(withName: "htJZPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZPBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softThreadLoopBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZPDew(on root: SCNNode) {
        if root.childNode(withName: "htJZPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZPDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softThreadLoopBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJZPGrass(on root: SCNNode) {
        if root.childNode(withName: "htJZPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZPGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softThreadLoopBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJZPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJZPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZPButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softThreadLoopBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZPStone(on root: SCNNode) {
        if root.childNode(withName: "htJZPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZPStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softThreadLoopBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZPSoil(on root: SCNNode) {
        if root.childNode(withName: "htJZPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZPSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softThreadLoopBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZPCloth(on root: SCNNode) {
        if root.childNode(withName: "htJZPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZPCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softThreadLoopBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZPBase(on root: SCNNode) {
        if root.childNode(withName: "htJZPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZPBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softThreadLoopBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZPShadow(on root: SCNNode) {
        if root.childNode(withName: "htJZPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZPShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softThreadLoopBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThreadLoopBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
