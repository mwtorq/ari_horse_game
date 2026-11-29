import SceneKit
import UIKit

/// Soft HT SoftWaterMeterBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterMeterBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGXABlooms(on: root)
        addGXAStems(on: root)
        addGXALeaves(on: root)
        addGXABees(on: root)
        addGXADew(on: root)
        addGXAGrass(on: root)
        addGXAButterfly(on: root)
        addGXAStone(on: root)
        addGXASoil(on: root)
        addGXACloth(on: root)
        addGXABase(on: root)
        addGXAShadow(on: root)
        polishSoftWaterMeterBarnMossCrestMaterials(on: root)
    }

    private static func addGXABlooms(on root: SCNNode) {
        if root.childNode(withName: "htGXABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXABlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterMeterBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXAStems(on root: SCNNode) {
        if root.childNode(withName: "htGXAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXAStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterMeterBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXALeaves(on root: SCNNode) {
        if root.childNode(withName: "htGXALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXALeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterMeterBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGXABees(on root: SCNNode) {
        if root.childNode(withName: "htGXABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXABees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterMeterBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXADew(on root: SCNNode) {
        if root.childNode(withName: "htGXADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXADew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterMeterBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGXAGrass(on root: SCNNode) {
        if root.childNode(withName: "htGXAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXAGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterMeterBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGXAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGXAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXAButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterMeterBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXAStone(on root: SCNNode) {
        if root.childNode(withName: "htGXAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXAStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterMeterBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXASoil(on root: SCNNode) {
        if root.childNode(withName: "htGXASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXASoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWaterMeterBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXACloth(on root: SCNNode) {
        if root.childNode(withName: "htGXACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXACloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWaterMeterBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXABase(on root: SCNNode) {
        if root.childNode(withName: "htGXABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXABase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWaterMeterBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXAShadow(on root: SCNNode) {
        if root.childNode(withName: "htGXAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXAShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWaterMeterBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterMeterBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
