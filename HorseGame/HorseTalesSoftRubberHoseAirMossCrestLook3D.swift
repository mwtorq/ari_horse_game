import SceneKit
import UIKit

/// Soft HT SoftRubberHoseAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRubberHoseAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addENWBlooms(on: root)
        addENWStems(on: root)
        addENWLeaves(on: root)
        addENWBees(on: root)
        addENWDew(on: root)
        addENWGrass(on: root)
        addENWButterfly(on: root)
        addENWStone(on: root)
        addENWSoil(on: root)
        addENWCloth(on: root)
        addENWBase(on: root)
        addENWShadow(on: root)
        polishSoftRubberHoseAirMossCrestMaterials(on: root)
    }

    private static func addENWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htENWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENWBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softRubberHoseAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENWStems(on root: SCNNode) {
        if root.childNode(withName: "htENWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENWStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softRubberHoseAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htENWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENWLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softRubberHoseAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addENWBees(on root: SCNNode) {
        if root.childNode(withName: "htENWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENWBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softRubberHoseAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENWDew(on root: SCNNode) {
        if root.childNode(withName: "htENWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENWDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softRubberHoseAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addENWGrass(on root: SCNNode) {
        if root.childNode(withName: "htENWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENWGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softRubberHoseAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addENWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htENWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENWButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softRubberHoseAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENWStone(on root: SCNNode) {
        if root.childNode(withName: "htENWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENWStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softRubberHoseAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENWSoil(on root: SCNNode) {
        if root.childNode(withName: "htENWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENWSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRubberHoseAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENWCloth(on root: SCNNode) {
        if root.childNode(withName: "htENWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENWCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRubberHoseAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENWBase(on root: SCNNode) {
        if root.childNode(withName: "htENWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENWBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRubberHoseAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENWShadow(on root: SCNNode) {
        if root.childNode(withName: "htENWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENWShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRubberHoseAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRubberHoseAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
