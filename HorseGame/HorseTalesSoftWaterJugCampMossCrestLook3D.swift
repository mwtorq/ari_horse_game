import SceneKit
import UIKit

/// Soft HT SoftWaterJugCampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterJugCampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFVOBlooms(on: root)
        addFVOStems(on: root)
        addFVOLeaves(on: root)
        addFVOBees(on: root)
        addFVODew(on: root)
        addFVOGrass(on: root)
        addFVOButterfly(on: root)
        addFVOStone(on: root)
        addFVOSoil(on: root)
        addFVOCloth(on: root)
        addFVOBase(on: root)
        addFVOShadow(on: root)
        polishSoftWaterJugCampMossCrestMaterials(on: root)
    }

    private static func addFVOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFVOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVOBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterJugCampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVOStems(on root: SCNNode) {
        if root.childNode(withName: "htFVOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVOStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterJugCampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFVOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVOLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterJugCampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFVOBees(on root: SCNNode) {
        if root.childNode(withName: "htFVOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVOBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterJugCampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVODew(on root: SCNNode) {
        if root.childNode(withName: "htFVODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVODew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterJugCampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFVOGrass(on root: SCNNode) {
        if root.childNode(withName: "htFVOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVOGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterJugCampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFVOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFVOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVOButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterJugCampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVOStone(on root: SCNNode) {
        if root.childNode(withName: "htFVOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVOStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterJugCampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVOSoil(on root: SCNNode) {
        if root.childNode(withName: "htFVOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVOSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWaterJugCampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVOCloth(on root: SCNNode) {
        if root.childNode(withName: "htFVOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVOCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWaterJugCampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVOBase(on root: SCNNode) {
        if root.childNode(withName: "htFVOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVOBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWaterJugCampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVOShadow(on root: SCNNode) {
        if root.childNode(withName: "htFVOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVOShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWaterJugCampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterJugCampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
