import SceneKit
import UIKit

/// Soft HT SoftFireExtinguisherMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFireExtinguisherMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEBCBlooms(on: root)
        addEBCStems(on: root)
        addEBCLeaves(on: root)
        addEBCBees(on: root)
        addEBCDew(on: root)
        addEBCGrass(on: root)
        addEBCButterfly(on: root)
        addEBCStone(on: root)
        addEBCSoil(on: root)
        addEBCCloth(on: root)
        addEBCBase(on: root)
        addEBCShadow(on: root)
        polishSoftFireExtinguisherMossCrestMaterials(on: root)
    }

    private static func addEBCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEBCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBCBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFireExtinguisherMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBCStems(on root: SCNNode) {
        if root.childNode(withName: "htEBCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBCStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFireExtinguisherMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEBCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBCLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFireExtinguisherMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEBCBees(on root: SCNNode) {
        if root.childNode(withName: "htEBCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBCBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFireExtinguisherMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBCDew(on root: SCNNode) {
        if root.childNode(withName: "htEBCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBCDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFireExtinguisherMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEBCGrass(on root: SCNNode) {
        if root.childNode(withName: "htEBCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBCGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFireExtinguisherMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEBCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEBCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBCButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFireExtinguisherMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBCStone(on root: SCNNode) {
        if root.childNode(withName: "htEBCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBCStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFireExtinguisherMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBCSoil(on root: SCNNode) {
        if root.childNode(withName: "htEBCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBCSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFireExtinguisherMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBCCloth(on root: SCNNode) {
        if root.childNode(withName: "htEBCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBCCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFireExtinguisherMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBCBase(on root: SCNNode) {
        if root.childNode(withName: "htEBCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBCBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFireExtinguisherMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBCShadow(on root: SCNNode) {
        if root.childNode(withName: "htEBCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBCShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFireExtinguisherMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFireExtinguisherMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
