import SceneKit
import UIKit

/// Soft HT SoftFenceTesterBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenceTesterBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFXOBlooms(on: root)
        addFXOStems(on: root)
        addFXOLeaves(on: root)
        addFXOBees(on: root)
        addFXODew(on: root)
        addFXOGrass(on: root)
        addFXOButterfly(on: root)
        addFXOStone(on: root)
        addFXOSoil(on: root)
        addFXOCloth(on: root)
        addFXOBase(on: root)
        addFXOShadow(on: root)
        polishSoftFenceTesterBarnMossCrestMaterials(on: root)
    }

    private static func addFXOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFXOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXOBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenceTesterBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXOStems(on root: SCNNode) {
        if root.childNode(withName: "htFXOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXOStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenceTesterBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFXOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXOLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenceTesterBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFXOBees(on root: SCNNode) {
        if root.childNode(withName: "htFXOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXOBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenceTesterBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXODew(on root: SCNNode) {
        if root.childNode(withName: "htFXODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXODew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenceTesterBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFXOGrass(on root: SCNNode) {
        if root.childNode(withName: "htFXOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXOGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenceTesterBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFXOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFXOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXOButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenceTesterBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXOStone(on root: SCNNode) {
        if root.childNode(withName: "htFXOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXOStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenceTesterBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXOSoil(on root: SCNNode) {
        if root.childNode(withName: "htFXOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXOSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFenceTesterBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXOCloth(on root: SCNNode) {
        if root.childNode(withName: "htFXOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXOCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFenceTesterBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXOBase(on root: SCNNode) {
        if root.childNode(withName: "htFXOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXOBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFenceTesterBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXOShadow(on root: SCNNode) {
        if root.childNode(withName: "htFXOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXOShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFenceTesterBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenceTesterBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
