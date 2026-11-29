import SceneKit
import UIKit

/// Soft HT SoftDuckHouseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDuckHouseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addASABlooms(on: root)
        addASAStems(on: root)
        addASALeaves(on: root)
        addASABees(on: root)
        addASADew(on: root)
        addASAGrass(on: root)
        addASAButterfly(on: root)
        addASAStone(on: root)
        addASASoil(on: root)
        addASACloth(on: root)
        addASABase(on: root)
        addASAShadow(on: root)
        polishSoftDuckHouseMossCrestMaterials(on: root)
    }

    private static func addASABlooms(on root: SCNNode) {
        if root.childNode(withName: "htASABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASABlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softDuckHouseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASAStems(on root: SCNNode) {
        if root.childNode(withName: "htASAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASAStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softDuckHouseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASALeaves(on root: SCNNode) {
        if root.childNode(withName: "htASALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASALeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softDuckHouseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addASABees(on root: SCNNode) {
        if root.childNode(withName: "htASABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASABees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softDuckHouseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASADew(on root: SCNNode) {
        if root.childNode(withName: "htASADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASADew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softDuckHouseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addASAGrass(on root: SCNNode) {
        if root.childNode(withName: "htASAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASAGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softDuckHouseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addASAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htASAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASAButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softDuckHouseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASAStone(on root: SCNNode) {
        if root.childNode(withName: "htASAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASAStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softDuckHouseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASASoil(on root: SCNNode) {
        if root.childNode(withName: "htASASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASASoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDuckHouseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASACloth(on root: SCNNode) {
        if root.childNode(withName: "htASACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASACloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDuckHouseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASABase(on root: SCNNode) {
        if root.childNode(withName: "htASABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASABase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDuckHouseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASAShadow(on root: SCNNode) {
        if root.childNode(withName: "htASAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASAShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDuckHouseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDuckHouseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
