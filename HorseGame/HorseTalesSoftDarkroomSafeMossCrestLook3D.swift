import SceneKit
import UIKit

/// Soft HT SoftDarkroomSafeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDarkroomSafeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCMDBlooms(on: root)
        addCMDStems(on: root)
        addCMDLeaves(on: root)
        addCMDBees(on: root)
        addCMDDew(on: root)
        addCMDGrass(on: root)
        addCMDButterfly(on: root)
        addCMDStone(on: root)
        addCMDSoil(on: root)
        addCMDCloth(on: root)
        addCMDBase(on: root)
        addCMDShadow(on: root)
        polishSoftDarkroomSafeMossCrestMaterials(on: root)
    }

    private static func addCMDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCMDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDarkroomSafeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMDStems(on root: SCNNode) {
        if root.childNode(withName: "htCMDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDarkroomSafeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCMDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDarkroomSafeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCMDBees(on root: SCNNode) {
        if root.childNode(withName: "htCMDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDarkroomSafeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMDDew(on root: SCNNode) {
        if root.childNode(withName: "htCMDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDarkroomSafeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCMDGrass(on root: SCNNode) {
        if root.childNode(withName: "htCMDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDarkroomSafeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCMDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCMDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDarkroomSafeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMDStone(on root: SCNNode) {
        if root.childNode(withName: "htCMDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDarkroomSafeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMDSoil(on root: SCNNode) {
        if root.childNode(withName: "htCMDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDarkroomSafeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMDCloth(on root: SCNNode) {
        if root.childNode(withName: "htCMDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDarkroomSafeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMDBase(on root: SCNNode) {
        if root.childNode(withName: "htCMDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDarkroomSafeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMDShadow(on root: SCNNode) {
        if root.childNode(withName: "htCMDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDarkroomSafeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDarkroomSafeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
