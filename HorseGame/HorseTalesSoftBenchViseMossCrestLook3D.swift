import SceneKit
import UIKit

/// Soft HT SoftBenchViseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBenchViseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCUJBlooms(on: root)
        addCUJStems(on: root)
        addCUJLeaves(on: root)
        addCUJBees(on: root)
        addCUJDew(on: root)
        addCUJGrass(on: root)
        addCUJButterfly(on: root)
        addCUJStone(on: root)
        addCUJSoil(on: root)
        addCUJCloth(on: root)
        addCUJBase(on: root)
        addCUJShadow(on: root)
        polishSoftBenchViseMossCrestMaterials(on: root)
    }

    private static func addCUJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCUJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUJBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBenchViseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUJStems(on root: SCNNode) {
        if root.childNode(withName: "htCUJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUJStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBenchViseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCUJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUJLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBenchViseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCUJBees(on root: SCNNode) {
        if root.childNode(withName: "htCUJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUJBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBenchViseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUJDew(on root: SCNNode) {
        if root.childNode(withName: "htCUJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUJDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBenchViseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCUJGrass(on root: SCNNode) {
        if root.childNode(withName: "htCUJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUJGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBenchViseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCUJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCUJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUJButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBenchViseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUJStone(on root: SCNNode) {
        if root.childNode(withName: "htCUJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUJStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBenchViseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUJSoil(on root: SCNNode) {
        if root.childNode(withName: "htCUJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUJSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBenchViseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUJCloth(on root: SCNNode) {
        if root.childNode(withName: "htCUJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUJCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBenchViseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUJBase(on root: SCNNode) {
        if root.childNode(withName: "htCUJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUJBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBenchViseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUJShadow(on root: SCNNode) {
        if root.childNode(withName: "htCUJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUJShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBenchViseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBenchViseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
