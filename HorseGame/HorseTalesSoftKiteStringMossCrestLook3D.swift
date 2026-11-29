import SceneKit
import UIKit

/// Soft HT SoftKiteStringMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKiteStringMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEeiBlooms(on: root)
        addEeiStems(on: root)
        addEeiLeaves(on: root)
        addEeiBees(on: root)
        addEeiDew(on: root)
        addEeiGrass(on: root)
        addEeiButterfly(on: root)
        addEeiStone(on: root)
        addEeiSoil(on: root)
        addEeiCloth(on: root)
        addEeiBase(on: root)
        addEeiShadow(on: root)
        polishSoftKiteStringMossCrestMaterials(on: root)
    }

    private static func addEeiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEeiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEeiBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softKiteStringMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEeiStems(on root: SCNNode) {
        if root.childNode(withName: "htEeiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEeiStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softKiteStringMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEeiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEeiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEeiLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softKiteStringMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEeiBees(on root: SCNNode) {
        if root.childNode(withName: "htEeiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEeiBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softKiteStringMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEeiDew(on root: SCNNode) {
        if root.childNode(withName: "htEeiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEeiDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softKiteStringMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEeiGrass(on root: SCNNode) {
        if root.childNode(withName: "htEeiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEeiGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softKiteStringMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEeiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEeiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEeiButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softKiteStringMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEeiStone(on root: SCNNode) {
        if root.childNode(withName: "htEeiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEeiStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softKiteStringMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEeiSoil(on root: SCNNode) {
        if root.childNode(withName: "htEeiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEeiSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKiteStringMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEeiCloth(on root: SCNNode) {
        if root.childNode(withName: "htEeiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEeiCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKiteStringMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEeiBase(on root: SCNNode) {
        if root.childNode(withName: "htEeiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEeiBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKiteStringMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEeiShadow(on root: SCNNode) {
        if root.childNode(withName: "htEeiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEeiShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKiteStringMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKiteStringMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
