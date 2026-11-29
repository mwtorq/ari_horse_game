import SceneKit
import UIKit

/// Soft HT SoftThreadBobbinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThreadBobbinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJZLBlooms(on: root)
        addJZLStems(on: root)
        addJZLLeaves(on: root)
        addJZLBees(on: root)
        addJZLDew(on: root)
        addJZLGrass(on: root)
        addJZLButterfly(on: root)
        addJZLStone(on: root)
        addJZLSoil(on: root)
        addJZLCloth(on: root)
        addJZLBase(on: root)
        addJZLShadow(on: root)
        polishSoftThreadBobbinMossCrestMaterials(on: root)
    }

    private static func addJZLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJZLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZLBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softThreadBobbinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZLStems(on root: SCNNode) {
        if root.childNode(withName: "htJZLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZLStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softThreadBobbinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJZLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZLLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softThreadBobbinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJZLBees(on root: SCNNode) {
        if root.childNode(withName: "htJZLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZLBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softThreadBobbinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZLDew(on root: SCNNode) {
        if root.childNode(withName: "htJZLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZLDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softThreadBobbinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJZLGrass(on root: SCNNode) {
        if root.childNode(withName: "htJZLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZLGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softThreadBobbinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJZLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJZLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZLButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softThreadBobbinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZLStone(on root: SCNNode) {
        if root.childNode(withName: "htJZLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZLStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softThreadBobbinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZLSoil(on root: SCNNode) {
        if root.childNode(withName: "htJZLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZLSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThreadBobbinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZLCloth(on root: SCNNode) {
        if root.childNode(withName: "htJZLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZLCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThreadBobbinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZLBase(on root: SCNNode) {
        if root.childNode(withName: "htJZLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZLBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThreadBobbinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZLShadow(on root: SCNNode) {
        if root.childNode(withName: "htJZLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZLShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThreadBobbinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThreadBobbinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
