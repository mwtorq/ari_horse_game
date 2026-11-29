import SceneKit
import UIKit

/// Soft HT SoftRaspberryRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRaspberryRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAKNBlooms(on: root)
        addAKNStems(on: root)
        addAKNLeaves(on: root)
        addAKNBees(on: root)
        addAKNDew(on: root)
        addAKNGrass(on: root)
        addAKNButterfly(on: root)
        addAKNStone(on: root)
        addAKNSoil(on: root)
        addAKNCloth(on: root)
        addAKNBase(on: root)
        addAKNShadow(on: root)
        polishSoftRaspberryRowMossCrestMaterials(on: root)
    }

    private static func addAKNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAKNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKNBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRaspberryRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKNStems(on root: SCNNode) {
        if root.childNode(withName: "htAKNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKNStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRaspberryRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAKNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKNLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRaspberryRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAKNBees(on root: SCNNode) {
        if root.childNode(withName: "htAKNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKNBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRaspberryRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKNDew(on root: SCNNode) {
        if root.childNode(withName: "htAKNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKNDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRaspberryRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAKNGrass(on root: SCNNode) {
        if root.childNode(withName: "htAKNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKNGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRaspberryRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAKNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAKNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKNButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRaspberryRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKNStone(on root: SCNNode) {
        if root.childNode(withName: "htAKNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKNStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRaspberryRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKNSoil(on root: SCNNode) {
        if root.childNode(withName: "htAKNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKNSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRaspberryRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKNCloth(on root: SCNNode) {
        if root.childNode(withName: "htAKNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKNCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRaspberryRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKNBase(on root: SCNNode) {
        if root.childNode(withName: "htAKNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKNBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRaspberryRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKNShadow(on root: SCNNode) {
        if root.childNode(withName: "htAKNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKNShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRaspberryRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRaspberryRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
