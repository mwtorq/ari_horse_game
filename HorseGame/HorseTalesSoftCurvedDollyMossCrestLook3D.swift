import SceneKit
import UIKit

/// Soft HT SoftCurvedDollyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCurvedDollyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEUOBlooms(on: root)
        addEUOStems(on: root)
        addEUOLeaves(on: root)
        addEUOBees(on: root)
        addEUODew(on: root)
        addEUOGrass(on: root)
        addEUOButterfly(on: root)
        addEUOStone(on: root)
        addEUOSoil(on: root)
        addEUOCloth(on: root)
        addEUOBase(on: root)
        addEUOShadow(on: root)
        polishSoftCurvedDollyMossCrestMaterials(on: root)
    }

    private static func addEUOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEUOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCurvedDollyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUOStems(on root: SCNNode) {
        if root.childNode(withName: "htEUOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCurvedDollyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEUOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCurvedDollyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEUOBees(on root: SCNNode) {
        if root.childNode(withName: "htEUOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCurvedDollyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUODew(on root: SCNNode) {
        if root.childNode(withName: "htEUODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCurvedDollyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEUOGrass(on root: SCNNode) {
        if root.childNode(withName: "htEUOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCurvedDollyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEUOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEUOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCurvedDollyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUOStone(on root: SCNNode) {
        if root.childNode(withName: "htEUOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCurvedDollyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUOSoil(on root: SCNNode) {
        if root.childNode(withName: "htEUOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCurvedDollyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUOCloth(on root: SCNNode) {
        if root.childNode(withName: "htEUOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCurvedDollyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUOBase(on root: SCNNode) {
        if root.childNode(withName: "htEUOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCurvedDollyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUOShadow(on root: SCNNode) {
        if root.childNode(withName: "htEUOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCurvedDollyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCurvedDollyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
