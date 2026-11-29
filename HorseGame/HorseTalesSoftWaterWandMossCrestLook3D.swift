import SceneKit
import UIKit

/// Soft HT SoftWaterWandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterWandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDMVBlooms(on: root)
        addDMVStems(on: root)
        addDMVLeaves(on: root)
        addDMVBees(on: root)
        addDMVDew(on: root)
        addDMVGrass(on: root)
        addDMVButterfly(on: root)
        addDMVStone(on: root)
        addDMVSoil(on: root)
        addDMVCloth(on: root)
        addDMVBase(on: root)
        addDMVShadow(on: root)
        polishSoftWaterWandMossCrestMaterials(on: root)
    }

    private static func addDMVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDMVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMVBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterWandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMVStems(on root: SCNNode) {
        if root.childNode(withName: "htDMVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMVStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterWandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDMVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMVLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterWandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDMVBees(on root: SCNNode) {
        if root.childNode(withName: "htDMVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMVBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterWandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMVDew(on root: SCNNode) {
        if root.childNode(withName: "htDMVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMVDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterWandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDMVGrass(on root: SCNNode) {
        if root.childNode(withName: "htDMVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMVGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterWandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDMVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDMVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMVButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterWandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMVStone(on root: SCNNode) {
        if root.childNode(withName: "htDMVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMVStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterWandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMVSoil(on root: SCNNode) {
        if root.childNode(withName: "htDMVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMVSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWaterWandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMVCloth(on root: SCNNode) {
        if root.childNode(withName: "htDMVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMVCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWaterWandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMVBase(on root: SCNNode) {
        if root.childNode(withName: "htDMVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMVBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWaterWandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMVShadow(on root: SCNNode) {
        if root.childNode(withName: "htDMVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMVShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWaterWandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterWandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
