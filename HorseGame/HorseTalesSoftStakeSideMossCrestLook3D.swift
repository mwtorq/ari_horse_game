import SceneKit
import UIKit

/// Soft HT SoftStakeSideMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStakeSideMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCBJBlooms(on: root)
        addCBJStems(on: root)
        addCBJLeaves(on: root)
        addCBJBees(on: root)
        addCBJDew(on: root)
        addCBJGrass(on: root)
        addCBJButterfly(on: root)
        addCBJStone(on: root)
        addCBJSoil(on: root)
        addCBJCloth(on: root)
        addCBJBase(on: root)
        addCBJShadow(on: root)
        polishSoftStakeSideMossCrestMaterials(on: root)
    }

    private static func addCBJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCBJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBJBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStakeSideMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBJStems(on root: SCNNode) {
        if root.childNode(withName: "htCBJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBJStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStakeSideMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCBJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBJLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStakeSideMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCBJBees(on root: SCNNode) {
        if root.childNode(withName: "htCBJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBJBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStakeSideMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBJDew(on root: SCNNode) {
        if root.childNode(withName: "htCBJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBJDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStakeSideMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCBJGrass(on root: SCNNode) {
        if root.childNode(withName: "htCBJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBJGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStakeSideMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCBJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCBJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBJButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStakeSideMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBJStone(on root: SCNNode) {
        if root.childNode(withName: "htCBJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBJStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStakeSideMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBJSoil(on root: SCNNode) {
        if root.childNode(withName: "htCBJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBJSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStakeSideMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBJCloth(on root: SCNNode) {
        if root.childNode(withName: "htCBJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBJCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStakeSideMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBJBase(on root: SCNNode) {
        if root.childNode(withName: "htCBJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBJBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStakeSideMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBJShadow(on root: SCNNode) {
        if root.childNode(withName: "htCBJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBJShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStakeSideMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStakeSideMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
