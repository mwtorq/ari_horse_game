import SceneKit
import UIKit

/// Soft HT SoftReducerAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReducerAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addENCBlooms(on: root)
        addENCStems(on: root)
        addENCLeaves(on: root)
        addENCBees(on: root)
        addENCDew(on: root)
        addENCGrass(on: root)
        addENCButterfly(on: root)
        addENCStone(on: root)
        addENCSoil(on: root)
        addENCCloth(on: root)
        addENCBase(on: root)
        addENCShadow(on: root)
        polishSoftReducerAirMossCrestMaterials(on: root)
    }

    private static func addENCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htENCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENCBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softReducerAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENCStems(on root: SCNNode) {
        if root.childNode(withName: "htENCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENCStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softReducerAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htENCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENCLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softReducerAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addENCBees(on root: SCNNode) {
        if root.childNode(withName: "htENCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENCBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softReducerAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENCDew(on root: SCNNode) {
        if root.childNode(withName: "htENCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENCDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softReducerAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addENCGrass(on root: SCNNode) {
        if root.childNode(withName: "htENCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENCGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softReducerAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addENCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htENCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENCButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softReducerAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENCStone(on root: SCNNode) {
        if root.childNode(withName: "htENCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENCStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softReducerAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENCSoil(on root: SCNNode) {
        if root.childNode(withName: "htENCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENCSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softReducerAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENCCloth(on root: SCNNode) {
        if root.childNode(withName: "htENCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENCCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softReducerAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENCBase(on root: SCNNode) {
        if root.childNode(withName: "htENCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENCBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softReducerAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENCShadow(on root: SCNNode) {
        if root.childNode(withName: "htENCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENCShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softReducerAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReducerAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
