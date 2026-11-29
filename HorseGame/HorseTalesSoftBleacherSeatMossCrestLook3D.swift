import SceneKit
import UIKit

/// Soft HT SoftBleacherSeatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBleacherSeatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addATDBlooms(on: root)
        addATDStems(on: root)
        addATDLeaves(on: root)
        addATDBees(on: root)
        addATDDew(on: root)
        addATDGrass(on: root)
        addATDButterfly(on: root)
        addATDStone(on: root)
        addATDSoil(on: root)
        addATDCloth(on: root)
        addATDBase(on: root)
        addATDShadow(on: root)
        polishSoftBleacherSeatMossCrestMaterials(on: root)
    }

    private static func addATDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htATDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATDBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBleacherSeatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATDStems(on root: SCNNode) {
        if root.childNode(withName: "htATDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATDStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBleacherSeatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htATDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATDLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBleacherSeatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addATDBees(on root: SCNNode) {
        if root.childNode(withName: "htATDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATDBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBleacherSeatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATDDew(on root: SCNNode) {
        if root.childNode(withName: "htATDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATDDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBleacherSeatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addATDGrass(on root: SCNNode) {
        if root.childNode(withName: "htATDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATDGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBleacherSeatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addATDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htATDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATDButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBleacherSeatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATDStone(on root: SCNNode) {
        if root.childNode(withName: "htATDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATDStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBleacherSeatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATDSoil(on root: SCNNode) {
        if root.childNode(withName: "htATDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATDSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBleacherSeatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATDCloth(on root: SCNNode) {
        if root.childNode(withName: "htATDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATDCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBleacherSeatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATDBase(on root: SCNNode) {
        if root.childNode(withName: "htATDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATDBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBleacherSeatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATDShadow(on root: SCNNode) {
        if root.childNode(withName: "htATDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATDShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBleacherSeatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBleacherSeatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
