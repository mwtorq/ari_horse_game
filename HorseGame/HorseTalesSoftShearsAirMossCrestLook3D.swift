import SceneKit
import UIKit

/// Soft HT SoftShearsAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShearsAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addELDBlooms(on: root)
        addELDStems(on: root)
        addELDLeaves(on: root)
        addELDBees(on: root)
        addELDDew(on: root)
        addELDGrass(on: root)
        addELDButterfly(on: root)
        addELDStone(on: root)
        addELDSoil(on: root)
        addELDCloth(on: root)
        addELDBase(on: root)
        addELDShadow(on: root)
        polishSoftShearsAirMossCrestMaterials(on: root)
    }

    private static func addELDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htELDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELDBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softShearsAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELDStems(on root: SCNNode) {
        if root.childNode(withName: "htELDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELDStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softShearsAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htELDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELDLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softShearsAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addELDBees(on root: SCNNode) {
        if root.childNode(withName: "htELDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELDBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softShearsAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELDDew(on root: SCNNode) {
        if root.childNode(withName: "htELDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELDDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softShearsAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addELDGrass(on root: SCNNode) {
        if root.childNode(withName: "htELDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELDGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softShearsAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addELDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htELDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELDButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softShearsAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELDStone(on root: SCNNode) {
        if root.childNode(withName: "htELDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELDStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softShearsAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELDSoil(on root: SCNNode) {
        if root.childNode(withName: "htELDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELDSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShearsAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELDCloth(on root: SCNNode) {
        if root.childNode(withName: "htELDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELDCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShearsAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELDBase(on root: SCNNode) {
        if root.childNode(withName: "htELDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELDBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShearsAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELDShadow(on root: SCNNode) {
        if root.childNode(withName: "htELDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELDShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShearsAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShearsAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
