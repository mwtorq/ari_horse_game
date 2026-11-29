import SceneKit
import UIKit

/// Soft HT SoftXrayCassetteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftXrayCassetteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCLXBlooms(on: root)
        addCLXStems(on: root)
        addCLXLeaves(on: root)
        addCLXBees(on: root)
        addCLXDew(on: root)
        addCLXGrass(on: root)
        addCLXButterfly(on: root)
        addCLXStone(on: root)
        addCLXSoil(on: root)
        addCLXCloth(on: root)
        addCLXBase(on: root)
        addCLXShadow(on: root)
        polishSoftXrayCassetteMossCrestMaterials(on: root)
    }

    private static func addCLXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCLXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLXBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softXrayCassetteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLXStems(on root: SCNNode) {
        if root.childNode(withName: "htCLXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLXStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softXrayCassetteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCLXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLXLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softXrayCassetteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCLXBees(on root: SCNNode) {
        if root.childNode(withName: "htCLXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLXBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softXrayCassetteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLXDew(on root: SCNNode) {
        if root.childNode(withName: "htCLXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLXDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softXrayCassetteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCLXGrass(on root: SCNNode) {
        if root.childNode(withName: "htCLXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLXGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softXrayCassetteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCLXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCLXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLXButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softXrayCassetteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLXStone(on root: SCNNode) {
        if root.childNode(withName: "htCLXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLXStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softXrayCassetteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLXSoil(on root: SCNNode) {
        if root.childNode(withName: "htCLXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLXSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softXrayCassetteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLXCloth(on root: SCNNode) {
        if root.childNode(withName: "htCLXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLXCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softXrayCassetteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLXBase(on root: SCNNode) {
        if root.childNode(withName: "htCLXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLXBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softXrayCassetteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLXShadow(on root: SCNNode) {
        if root.childNode(withName: "htCLXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLXShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softXrayCassetteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftXrayCassetteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
