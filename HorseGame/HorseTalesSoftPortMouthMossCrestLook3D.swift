import SceneKit
import UIKit

/// Soft HT SoftPortMouthMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPortMouthMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAXCBlooms(on: root)
        addAXCStems(on: root)
        addAXCLeaves(on: root)
        addAXCBees(on: root)
        addAXCDew(on: root)
        addAXCGrass(on: root)
        addAXCButterfly(on: root)
        addAXCStone(on: root)
        addAXCSoil(on: root)
        addAXCCloth(on: root)
        addAXCBase(on: root)
        addAXCShadow(on: root)
        polishSoftPortMouthMossCrestMaterials(on: root)
    }

    private static func addAXCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAXCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXCBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPortMouthMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXCStems(on root: SCNNode) {
        if root.childNode(withName: "htAXCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXCStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPortMouthMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAXCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXCLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPortMouthMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAXCBees(on root: SCNNode) {
        if root.childNode(withName: "htAXCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXCBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPortMouthMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXCDew(on root: SCNNode) {
        if root.childNode(withName: "htAXCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXCDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPortMouthMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAXCGrass(on root: SCNNode) {
        if root.childNode(withName: "htAXCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXCGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPortMouthMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAXCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAXCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXCButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPortMouthMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXCStone(on root: SCNNode) {
        if root.childNode(withName: "htAXCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXCStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPortMouthMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXCSoil(on root: SCNNode) {
        if root.childNode(withName: "htAXCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXCSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPortMouthMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXCCloth(on root: SCNNode) {
        if root.childNode(withName: "htAXCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXCCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPortMouthMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXCBase(on root: SCNNode) {
        if root.childNode(withName: "htAXCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXCBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPortMouthMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXCShadow(on root: SCNNode) {
        if root.childNode(withName: "htAXCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXCShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPortMouthMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPortMouthMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
