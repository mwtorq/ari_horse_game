import SceneKit
import UIKit

/// Soft HT SoftBoltLatchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBoltLatchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCOJBlooms(on: root)
        addCOJStems(on: root)
        addCOJLeaves(on: root)
        addCOJBees(on: root)
        addCOJDew(on: root)
        addCOJGrass(on: root)
        addCOJButterfly(on: root)
        addCOJStone(on: root)
        addCOJSoil(on: root)
        addCOJCloth(on: root)
        addCOJBase(on: root)
        addCOJShadow(on: root)
        polishSoftBoltLatchMossCrestMaterials(on: root)
    }

    private static func addCOJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCOJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOJBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBoltLatchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOJStems(on root: SCNNode) {
        if root.childNode(withName: "htCOJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOJStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBoltLatchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCOJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCOJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOJLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBoltLatchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCOJBees(on root: SCNNode) {
        if root.childNode(withName: "htCOJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOJBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBoltLatchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOJDew(on root: SCNNode) {
        if root.childNode(withName: "htCOJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOJDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBoltLatchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCOJGrass(on root: SCNNode) {
        if root.childNode(withName: "htCOJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOJGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBoltLatchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCOJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCOJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOJButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBoltLatchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOJStone(on root: SCNNode) {
        if root.childNode(withName: "htCOJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOJStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBoltLatchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCOJSoil(on root: SCNNode) {
        if root.childNode(withName: "htCOJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOJSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBoltLatchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOJCloth(on root: SCNNode) {
        if root.childNode(withName: "htCOJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOJCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBoltLatchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOJBase(on root: SCNNode) {
        if root.childNode(withName: "htCOJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOJBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBoltLatchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOJShadow(on root: SCNNode) {
        if root.childNode(withName: "htCOJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOJShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBoltLatchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBoltLatchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
