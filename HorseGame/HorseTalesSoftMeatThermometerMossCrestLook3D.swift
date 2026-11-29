import SceneKit
import UIKit

/// Soft HT SoftMeatThermometerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMeatThermometerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDXMBlooms(on: root)
        addDXMStems(on: root)
        addDXMLeaves(on: root)
        addDXMBees(on: root)
        addDXMDew(on: root)
        addDXMGrass(on: root)
        addDXMButterfly(on: root)
        addDXMStone(on: root)
        addDXMSoil(on: root)
        addDXMCloth(on: root)
        addDXMBase(on: root)
        addDXMShadow(on: root)
        polishSoftMeatThermometerMossCrestMaterials(on: root)
    }

    private static func addDXMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDXMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXMBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softMeatThermometerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXMStems(on root: SCNNode) {
        if root.childNode(withName: "htDXMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXMStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softMeatThermometerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDXMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXMLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softMeatThermometerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDXMBees(on root: SCNNode) {
        if root.childNode(withName: "htDXMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXMBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softMeatThermometerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXMDew(on root: SCNNode) {
        if root.childNode(withName: "htDXMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXMDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softMeatThermometerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDXMGrass(on root: SCNNode) {
        if root.childNode(withName: "htDXMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXMGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softMeatThermometerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDXMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDXMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXMButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softMeatThermometerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXMStone(on root: SCNNode) {
        if root.childNode(withName: "htDXMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXMStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softMeatThermometerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXMSoil(on root: SCNNode) {
        if root.childNode(withName: "htDXMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXMSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMeatThermometerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXMCloth(on root: SCNNode) {
        if root.childNode(withName: "htDXMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXMCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMeatThermometerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXMBase(on root: SCNNode) {
        if root.childNode(withName: "htDXMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXMBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMeatThermometerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXMShadow(on root: SCNNode) {
        if root.childNode(withName: "htDXMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXMShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMeatThermometerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMeatThermometerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
