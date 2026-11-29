import SceneKit
import UIKit

/// Soft HT SoftNibblerAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNibblerAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addELCBlooms(on: root)
        addELCStems(on: root)
        addELCLeaves(on: root)
        addELCBees(on: root)
        addELCDew(on: root)
        addELCGrass(on: root)
        addELCButterfly(on: root)
        addELCStone(on: root)
        addELCSoil(on: root)
        addELCCloth(on: root)
        addELCBase(on: root)
        addELCShadow(on: root)
        polishSoftNibblerAirMossCrestMaterials(on: root)
    }

    private static func addELCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htELCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELCBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNibblerAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELCStems(on root: SCNNode) {
        if root.childNode(withName: "htELCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELCStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNibblerAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htELCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELCLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNibblerAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addELCBees(on root: SCNNode) {
        if root.childNode(withName: "htELCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELCBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNibblerAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELCDew(on root: SCNNode) {
        if root.childNode(withName: "htELCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELCDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNibblerAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addELCGrass(on root: SCNNode) {
        if root.childNode(withName: "htELCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELCGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNibblerAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addELCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htELCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELCButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNibblerAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELCStone(on root: SCNNode) {
        if root.childNode(withName: "htELCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELCStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNibblerAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELCSoil(on root: SCNNode) {
        if root.childNode(withName: "htELCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELCSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNibblerAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELCCloth(on root: SCNNode) {
        if root.childNode(withName: "htELCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELCCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNibblerAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELCBase(on root: SCNNode) {
        if root.childNode(withName: "htELCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELCBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNibblerAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELCShadow(on root: SCNNode) {
        if root.childNode(withName: "htELCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELCShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNibblerAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNibblerAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
