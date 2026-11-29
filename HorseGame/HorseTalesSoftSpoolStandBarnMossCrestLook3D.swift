import SceneKit
import UIKit

/// Soft HT SoftSpoolStandBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpoolStandBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKCDBlooms(on: root)
        addKCDStems(on: root)
        addKCDLeaves(on: root)
        addKCDBees(on: root)
        addKCDDew(on: root)
        addKCDGrass(on: root)
        addKCDButterfly(on: root)
        addKCDStone(on: root)
        addKCDSoil(on: root)
        addKCDCloth(on: root)
        addKCDBase(on: root)
        addKCDShadow(on: root)
        polishSoftSpoolStandBarnMossCrestMaterials(on: root)
    }

    private static func addKCDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKCDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpoolStandBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCDStems(on root: SCNNode) {
        if root.childNode(withName: "htKCDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpoolStandBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKCDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpoolStandBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKCDBees(on root: SCNNode) {
        if root.childNode(withName: "htKCDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpoolStandBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCDDew(on root: SCNNode) {
        if root.childNode(withName: "htKCDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpoolStandBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKCDGrass(on root: SCNNode) {
        if root.childNode(withName: "htKCDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpoolStandBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKCDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKCDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpoolStandBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCDStone(on root: SCNNode) {
        if root.childNode(withName: "htKCDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpoolStandBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCDSoil(on root: SCNNode) {
        if root.childNode(withName: "htKCDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpoolStandBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCDCloth(on root: SCNNode) {
        if root.childNode(withName: "htKCDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpoolStandBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCDBase(on root: SCNNode) {
        if root.childNode(withName: "htKCDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpoolStandBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCDShadow(on root: SCNNode) {
        if root.childNode(withName: "htKCDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpoolStandBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpoolStandBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
