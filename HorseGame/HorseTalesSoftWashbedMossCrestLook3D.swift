import SceneKit
import UIKit

/// Soft HT SoftWashbedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWashbedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHufBlooms(on: root)
        addHufStems(on: root)
        addHufLeaves(on: root)
        addHufBees(on: root)
        addHufDew(on: root)
        addHufGrass(on: root)
        addHufButterfly(on: root)
        addHufStone(on: root)
        addHufSoil(on: root)
        addHufCloth(on: root)
        addHufBase(on: root)
        addHufShadow(on: root)
        polishSoftWashbedMossCrestMaterials(on: root)
    }

    private static func addHufBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHufBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHufBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWashbedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHufStems(on root: SCNNode) {
        if root.childNode(withName: "htHufStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHufStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWashbedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHufLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHufLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHufLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWashbedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHufBees(on root: SCNNode) {
        if root.childNode(withName: "htHufBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHufBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWashbedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHufDew(on root: SCNNode) {
        if root.childNode(withName: "htHufDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHufDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWashbedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHufGrass(on root: SCNNode) {
        if root.childNode(withName: "htHufGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHufGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWashbedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHufButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHufButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHufButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWashbedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHufStone(on root: SCNNode) {
        if root.childNode(withName: "htHufStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHufStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWashbedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHufSoil(on root: SCNNode) {
        if root.childNode(withName: "htHufSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHufSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWashbedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHufCloth(on root: SCNNode) {
        if root.childNode(withName: "htHufCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHufCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWashbedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHufBase(on root: SCNNode) {
        if root.childNode(withName: "htHufBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHufBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWashbedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHufShadow(on root: SCNNode) {
        if root.childNode(withName: "htHufShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHufShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWashbedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWashbedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
