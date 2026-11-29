import SceneKit
import UIKit

/// Soft HT SoftFurrowerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFurrowerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDMOBlooms(on: root)
        addDMOStems(on: root)
        addDMOLeaves(on: root)
        addDMOBees(on: root)
        addDMODew(on: root)
        addDMOGrass(on: root)
        addDMOButterfly(on: root)
        addDMOStone(on: root)
        addDMOSoil(on: root)
        addDMOCloth(on: root)
        addDMOBase(on: root)
        addDMOShadow(on: root)
        polishSoftFurrowerMossCrestMaterials(on: root)
    }

    private static func addDMOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDMOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMOBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFurrowerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMOStems(on root: SCNNode) {
        if root.childNode(withName: "htDMOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMOStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFurrowerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDMOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMOLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFurrowerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDMOBees(on root: SCNNode) {
        if root.childNode(withName: "htDMOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMOBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFurrowerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMODew(on root: SCNNode) {
        if root.childNode(withName: "htDMODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMODew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFurrowerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDMOGrass(on root: SCNNode) {
        if root.childNode(withName: "htDMOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMOGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFurrowerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDMOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDMOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMOButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFurrowerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMOStone(on root: SCNNode) {
        if root.childNode(withName: "htDMOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMOStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFurrowerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMOSoil(on root: SCNNode) {
        if root.childNode(withName: "htDMOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMOSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFurrowerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMOCloth(on root: SCNNode) {
        if root.childNode(withName: "htDMOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMOCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFurrowerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMOBase(on root: SCNNode) {
        if root.childNode(withName: "htDMOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMOBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFurrowerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMOShadow(on root: SCNNode) {
        if root.childNode(withName: "htDMOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMOShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFurrowerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFurrowerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
