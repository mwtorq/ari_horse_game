import SceneKit
import UIKit

/// Soft HT SoftSlovakTumblerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSlovakTumblerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBQZBlooms(on: root)
        addBQZStems(on: root)
        addBQZLeaves(on: root)
        addBQZBees(on: root)
        addBQZDew(on: root)
        addBQZGrass(on: root)
        addBQZButterfly(on: root)
        addBQZStone(on: root)
        addBQZSoil(on: root)
        addBQZCloth(on: root)
        addBQZBase(on: root)
        addBQZShadow(on: root)
        polishSoftSlovakTumblerMossCrestMaterials(on: root)
    }

    private static func addBQZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBQZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQZBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSlovakTumblerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQZStems(on root: SCNNode) {
        if root.childNode(withName: "htBQZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQZStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSlovakTumblerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBQZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQZLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSlovakTumblerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBQZBees(on root: SCNNode) {
        if root.childNode(withName: "htBQZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQZBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSlovakTumblerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQZDew(on root: SCNNode) {
        if root.childNode(withName: "htBQZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQZDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSlovakTumblerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBQZGrass(on root: SCNNode) {
        if root.childNode(withName: "htBQZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQZGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSlovakTumblerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBQZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBQZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQZButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSlovakTumblerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQZStone(on root: SCNNode) {
        if root.childNode(withName: "htBQZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQZStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSlovakTumblerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQZSoil(on root: SCNNode) {
        if root.childNode(withName: "htBQZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQZSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSlovakTumblerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQZCloth(on root: SCNNode) {
        if root.childNode(withName: "htBQZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQZCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSlovakTumblerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQZBase(on root: SCNNode) {
        if root.childNode(withName: "htBQZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQZBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSlovakTumblerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQZShadow(on root: SCNNode) {
        if root.childNode(withName: "htBQZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQZShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSlovakTumblerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSlovakTumblerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
