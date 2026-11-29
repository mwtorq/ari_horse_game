import SceneKit
import UIKit

/// Soft HT SoftPennantStandBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPennantStandBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIWDBlooms(on: root)
        addIWDStems(on: root)
        addIWDLeaves(on: root)
        addIWDBees(on: root)
        addIWDDew(on: root)
        addIWDGrass(on: root)
        addIWDButterfly(on: root)
        addIWDStone(on: root)
        addIWDSoil(on: root)
        addIWDCloth(on: root)
        addIWDBase(on: root)
        addIWDShadow(on: root)
        polishSoftPennantStandBarnMossCrestMaterials(on: root)
    }

    private static func addIWDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIWDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPennantStandBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWDStems(on root: SCNNode) {
        if root.childNode(withName: "htIWDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPennantStandBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIWDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPennantStandBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIWDBees(on root: SCNNode) {
        if root.childNode(withName: "htIWDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPennantStandBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWDDew(on root: SCNNode) {
        if root.childNode(withName: "htIWDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPennantStandBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIWDGrass(on root: SCNNode) {
        if root.childNode(withName: "htIWDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPennantStandBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIWDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIWDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPennantStandBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWDStone(on root: SCNNode) {
        if root.childNode(withName: "htIWDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPennantStandBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWDSoil(on root: SCNNode) {
        if root.childNode(withName: "htIWDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPennantStandBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWDCloth(on root: SCNNode) {
        if root.childNode(withName: "htIWDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPennantStandBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWDBase(on root: SCNNode) {
        if root.childNode(withName: "htIWDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPennantStandBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWDShadow(on root: SCNNode) {
        if root.childNode(withName: "htIWDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPennantStandBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPennantStandBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
