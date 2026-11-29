import SceneKit
import UIKit

/// Soft HT SoftHoseCaddyAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoseCaddyAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEODBlooms(on: root)
        addEODStems(on: root)
        addEODLeaves(on: root)
        addEODBees(on: root)
        addEODDew(on: root)
        addEODGrass(on: root)
        addEODButterfly(on: root)
        addEODStone(on: root)
        addEODSoil(on: root)
        addEODCloth(on: root)
        addEODBase(on: root)
        addEODShadow(on: root)
        polishSoftHoseCaddyAirMossCrestMaterials(on: root)
    }

    private static func addEODBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEODBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEODBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoseCaddyAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEODStems(on root: SCNNode) {
        if root.childNode(withName: "htEODStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEODStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoseCaddyAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEODLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEODLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEODLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoseCaddyAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEODBees(on root: SCNNode) {
        if root.childNode(withName: "htEODBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEODBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoseCaddyAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEODDew(on root: SCNNode) {
        if root.childNode(withName: "htEODDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEODDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoseCaddyAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEODGrass(on root: SCNNode) {
        if root.childNode(withName: "htEODGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEODGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoseCaddyAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEODButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEODButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEODButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoseCaddyAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEODStone(on root: SCNNode) {
        if root.childNode(withName: "htEODStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEODStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoseCaddyAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEODSoil(on root: SCNNode) {
        if root.childNode(withName: "htEODSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEODSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHoseCaddyAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEODCloth(on root: SCNNode) {
        if root.childNode(withName: "htEODCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEODCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHoseCaddyAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEODBase(on root: SCNNode) {
        if root.childNode(withName: "htEODBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEODBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHoseCaddyAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEODShadow(on root: SCNNode) {
        if root.childNode(withName: "htEODShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEODShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHoseCaddyAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoseCaddyAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
