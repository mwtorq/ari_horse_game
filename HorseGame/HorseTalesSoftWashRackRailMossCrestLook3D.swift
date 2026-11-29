import SceneKit
import UIKit

/// Soft HT SoftWashRackRailMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWashRackRailMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHFOBlooms(on: root)
        addHFOStems(on: root)
        addHFOLeaves(on: root)
        addHFOBees(on: root)
        addHFODew(on: root)
        addHFOGrass(on: root)
        addHFOButterfly(on: root)
        addHFOStone(on: root)
        addHFOSoil(on: root)
        addHFOCloth(on: root)
        addHFOBase(on: root)
        addHFOShadow(on: root)
        polishSoftWashRackRailMossCrestMaterials(on: root)
    }

    private static func addHFOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHFOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFOBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softWashRackRailMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFOStems(on root: SCNNode) {
        if root.childNode(withName: "htHFOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFOStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softWashRackRailMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHFOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFOLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softWashRackRailMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHFOBees(on root: SCNNode) {
        if root.childNode(withName: "htHFOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFOBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softWashRackRailMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFODew(on root: SCNNode) {
        if root.childNode(withName: "htHFODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softWashRackRailMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHFOGrass(on root: SCNNode) {
        if root.childNode(withName: "htHFOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFOGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softWashRackRailMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHFOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHFOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFOButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softWashRackRailMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFOStone(on root: SCNNode) {
        if root.childNode(withName: "htHFOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFOStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softWashRackRailMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFOSoil(on root: SCNNode) {
        if root.childNode(withName: "htHFOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFOSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWashRackRailMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFOCloth(on root: SCNNode) {
        if root.childNode(withName: "htHFOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFOCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWashRackRailMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFOBase(on root: SCNNode) {
        if root.childNode(withName: "htHFOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFOBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWashRackRailMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFOShadow(on root: SCNNode) {
        if root.childNode(withName: "htHFOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFOShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWashRackRailMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWashRackRailMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
