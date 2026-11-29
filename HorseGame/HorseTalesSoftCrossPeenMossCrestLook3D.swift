import SceneKit
import UIKit

/// Soft HT SoftCrossPeenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrossPeenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCDOBlooms(on: root)
        addCDOStems(on: root)
        addCDOLeaves(on: root)
        addCDOBees(on: root)
        addCDODew(on: root)
        addCDOGrass(on: root)
        addCDOButterfly(on: root)
        addCDOStone(on: root)
        addCDOSoil(on: root)
        addCDOCloth(on: root)
        addCDOBase(on: root)
        addCDOShadow(on: root)
        polishSoftCrossPeenMossCrestMaterials(on: root)
    }

    private static func addCDOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCDOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDOBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrossPeenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDOStems(on root: SCNNode) {
        if root.childNode(withName: "htCDOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDOStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrossPeenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCDOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDOLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrossPeenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCDOBees(on root: SCNNode) {
        if root.childNode(withName: "htCDOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDOBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrossPeenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDODew(on root: SCNNode) {
        if root.childNode(withName: "htCDODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDODew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrossPeenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCDOGrass(on root: SCNNode) {
        if root.childNode(withName: "htCDOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDOGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrossPeenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCDOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCDOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDOButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrossPeenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDOStone(on root: SCNNode) {
        if root.childNode(withName: "htCDOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDOStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrossPeenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDOSoil(on root: SCNNode) {
        if root.childNode(withName: "htCDOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDOSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrossPeenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDOCloth(on root: SCNNode) {
        if root.childNode(withName: "htCDOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDOCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrossPeenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDOBase(on root: SCNNode) {
        if root.childNode(withName: "htCDOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDOBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrossPeenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDOShadow(on root: SCNNode) {
        if root.childNode(withName: "htCDOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDOShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrossPeenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrossPeenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
