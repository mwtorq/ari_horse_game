import SceneKit
import UIKit

/// Soft HT SoftUmbrellaStandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftUmbrellaStandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIajBlooms(on: root)
        addIajStems(on: root)
        addIajLeaves(on: root)
        addIajBees(on: root)
        addIajDew(on: root)
        addIajGrass(on: root)
        addIajButterfly(on: root)
        addIajStone(on: root)
        addIajSoil(on: root)
        addIajCloth(on: root)
        addIajBase(on: root)
        addIajShadow(on: root)
        polishSoftUmbrellaStandMossCrestMaterials(on: root)
    }

    private static func addIajBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIajBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIajBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softUmbrellaStandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIajStems(on root: SCNNode) {
        if root.childNode(withName: "htIajStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIajStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softUmbrellaStandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIajLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIajLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIajLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softUmbrellaStandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIajBees(on root: SCNNode) {
        if root.childNode(withName: "htIajBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIajBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softUmbrellaStandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIajDew(on root: SCNNode) {
        if root.childNode(withName: "htIajDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIajDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softUmbrellaStandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIajGrass(on root: SCNNode) {
        if root.childNode(withName: "htIajGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIajGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softUmbrellaStandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIajButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIajButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIajButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softUmbrellaStandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIajStone(on root: SCNNode) {
        if root.childNode(withName: "htIajStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIajStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softUmbrellaStandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIajSoil(on root: SCNNode) {
        if root.childNode(withName: "htIajSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIajSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softUmbrellaStandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIajCloth(on root: SCNNode) {
        if root.childNode(withName: "htIajCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIajCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softUmbrellaStandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIajBase(on root: SCNNode) {
        if root.childNode(withName: "htIajBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIajBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softUmbrellaStandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIajShadow(on root: SCNNode) {
        if root.childNode(withName: "htIajShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIajShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softUmbrellaStandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftUmbrellaStandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
