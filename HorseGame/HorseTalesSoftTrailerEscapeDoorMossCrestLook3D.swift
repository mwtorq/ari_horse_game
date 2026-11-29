import SceneKit
import UIKit

/// Soft HT SoftTrailerEscapeDoorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrailerEscapeDoorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFUMBlooms(on: root)
        addFUMStems(on: root)
        addFUMLeaves(on: root)
        addFUMBees(on: root)
        addFUMDew(on: root)
        addFUMGrass(on: root)
        addFUMButterfly(on: root)
        addFUMStone(on: root)
        addFUMSoil(on: root)
        addFUMCloth(on: root)
        addFUMBase(on: root)
        addFUMShadow(on: root)
        polishSoftTrailerEscapeDoorMossCrestMaterials(on: root)
    }

    private static func addFUMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFUMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUMBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrailerEscapeDoorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUMStems(on root: SCNNode) {
        if root.childNode(withName: "htFUMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUMStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrailerEscapeDoorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFUMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUMLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrailerEscapeDoorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFUMBees(on root: SCNNode) {
        if root.childNode(withName: "htFUMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUMBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrailerEscapeDoorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUMDew(on root: SCNNode) {
        if root.childNode(withName: "htFUMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUMDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrailerEscapeDoorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFUMGrass(on root: SCNNode) {
        if root.childNode(withName: "htFUMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUMGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrailerEscapeDoorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFUMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFUMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUMButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrailerEscapeDoorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUMStone(on root: SCNNode) {
        if root.childNode(withName: "htFUMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUMStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrailerEscapeDoorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUMSoil(on root: SCNNode) {
        if root.childNode(withName: "htFUMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUMSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrailerEscapeDoorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUMCloth(on root: SCNNode) {
        if root.childNode(withName: "htFUMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUMCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrailerEscapeDoorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUMBase(on root: SCNNode) {
        if root.childNode(withName: "htFUMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUMBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrailerEscapeDoorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUMShadow(on root: SCNNode) {
        if root.childNode(withName: "htFUMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUMShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrailerEscapeDoorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrailerEscapeDoorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
