import SceneKit
import UIKit

/// Soft HT SoftPinkEarthCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPinkEarthCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEviBlooms(on: root)
        addEviStems(on: root)
        addEviLeaves(on: root)
        addEviBees(on: root)
        addEviDew(on: root)
        addEviGrass(on: root)
        addEviButterfly(on: root)
        addEviStone(on: root)
        addEviSoil(on: root)
        addEviCloth(on: root)
        addEviBase(on: root)
        addEviShadow(on: root)
        polishSoftPinkEarthCrestMaterials(on: root)
    }

    private static func addEviBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEviBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEviBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPinkEarthCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEviStems(on root: SCNNode) {
        if root.childNode(withName: "htEviStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEviStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPinkEarthCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEviLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEviLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEviLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPinkEarthCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEviBees(on root: SCNNode) {
        if root.childNode(withName: "htEviBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEviBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPinkEarthCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEviDew(on root: SCNNode) {
        if root.childNode(withName: "htEviDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEviDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPinkEarthCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEviGrass(on root: SCNNode) {
        if root.childNode(withName: "htEviGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEviGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPinkEarthCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEviButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEviButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEviButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPinkEarthCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEviStone(on root: SCNNode) {
        if root.childNode(withName: "htEviStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEviStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPinkEarthCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEviSoil(on root: SCNNode) {
        if root.childNode(withName: "htEviSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEviSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPinkEarthCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEviCloth(on root: SCNNode) {
        if root.childNode(withName: "htEviCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEviCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPinkEarthCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEviBase(on root: SCNNode) {
        if root.childNode(withName: "htEviBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEviBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPinkEarthCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEviShadow(on root: SCNNode) {
        if root.childNode(withName: "htEviShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEviShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPinkEarthCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPinkEarthCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
