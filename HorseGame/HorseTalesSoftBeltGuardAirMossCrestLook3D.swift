import SceneKit
import UIKit

/// Soft HT SoftBeltGuardAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBeltGuardAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEMDBlooms(on: root)
        addEMDStems(on: root)
        addEMDLeaves(on: root)
        addEMDBees(on: root)
        addEMDDew(on: root)
        addEMDGrass(on: root)
        addEMDButterfly(on: root)
        addEMDStone(on: root)
        addEMDSoil(on: root)
        addEMDCloth(on: root)
        addEMDBase(on: root)
        addEMDShadow(on: root)
        polishSoftBeltGuardAirMossCrestMaterials(on: root)
    }

    private static func addEMDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEMDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBeltGuardAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMDStems(on root: SCNNode) {
        if root.childNode(withName: "htEMDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBeltGuardAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEMDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBeltGuardAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEMDBees(on root: SCNNode) {
        if root.childNode(withName: "htEMDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBeltGuardAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMDDew(on root: SCNNode) {
        if root.childNode(withName: "htEMDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBeltGuardAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEMDGrass(on root: SCNNode) {
        if root.childNode(withName: "htEMDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBeltGuardAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEMDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEMDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBeltGuardAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMDStone(on root: SCNNode) {
        if root.childNode(withName: "htEMDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBeltGuardAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMDSoil(on root: SCNNode) {
        if root.childNode(withName: "htEMDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBeltGuardAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMDCloth(on root: SCNNode) {
        if root.childNode(withName: "htEMDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBeltGuardAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMDBase(on root: SCNNode) {
        if root.childNode(withName: "htEMDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBeltGuardAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMDShadow(on root: SCNNode) {
        if root.childNode(withName: "htEMDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBeltGuardAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBeltGuardAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
