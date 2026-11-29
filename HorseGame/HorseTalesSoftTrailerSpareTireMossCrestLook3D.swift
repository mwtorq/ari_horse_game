import SceneKit
import UIKit

/// Soft HT SoftTrailerSpareTireMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrailerSpareTireMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFUSBlooms(on: root)
        addFUSStems(on: root)
        addFUSLeaves(on: root)
        addFUSBees(on: root)
        addFUSDew(on: root)
        addFUSGrass(on: root)
        addFUSButterfly(on: root)
        addFUSStone(on: root)
        addFUSSoil(on: root)
        addFUSCloth(on: root)
        addFUSBase(on: root)
        addFUSShadow(on: root)
        polishSoftTrailerSpareTireMossCrestMaterials(on: root)
    }

    private static func addFUSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFUSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUSBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrailerSpareTireMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUSStems(on root: SCNNode) {
        if root.childNode(withName: "htFUSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUSStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrailerSpareTireMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFUSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUSLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrailerSpareTireMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFUSBees(on root: SCNNode) {
        if root.childNode(withName: "htFUSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUSBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrailerSpareTireMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUSDew(on root: SCNNode) {
        if root.childNode(withName: "htFUSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUSDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrailerSpareTireMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFUSGrass(on root: SCNNode) {
        if root.childNode(withName: "htFUSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUSGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrailerSpareTireMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFUSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFUSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUSButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrailerSpareTireMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUSStone(on root: SCNNode) {
        if root.childNode(withName: "htFUSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUSStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrailerSpareTireMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUSSoil(on root: SCNNode) {
        if root.childNode(withName: "htFUSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUSSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTrailerSpareTireMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUSCloth(on root: SCNNode) {
        if root.childNode(withName: "htFUSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUSCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTrailerSpareTireMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUSBase(on root: SCNNode) {
        if root.childNode(withName: "htFUSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUSBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTrailerSpareTireMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUSShadow(on root: SCNNode) {
        if root.childNode(withName: "htFUSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUSShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTrailerSpareTireMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrailerSpareTireMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
