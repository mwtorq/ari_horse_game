import SceneKit
import UIKit

/// Soft HT SoftSpadeBitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpadeBitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDDRBlooms(on: root)
        addDDRStems(on: root)
        addDDRLeaves(on: root)
        addDDRBees(on: root)
        addDDRDew(on: root)
        addDDRGrass(on: root)
        addDDRButterfly(on: root)
        addDDRStone(on: root)
        addDDRSoil(on: root)
        addDDRCloth(on: root)
        addDDRBase(on: root)
        addDDRShadow(on: root)
        polishSoftSpadeBitMossCrestMaterials(on: root)
    }

    private static func addDDRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDDRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpadeBitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDRStems(on root: SCNNode) {
        if root.childNode(withName: "htDDRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpadeBitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDDRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpadeBitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDDRBees(on root: SCNNode) {
        if root.childNode(withName: "htDDRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpadeBitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDRDew(on root: SCNNode) {
        if root.childNode(withName: "htDDRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpadeBitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDDRGrass(on root: SCNNode) {
        if root.childNode(withName: "htDDRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpadeBitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDDRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDDRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpadeBitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDRStone(on root: SCNNode) {
        if root.childNode(withName: "htDDRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpadeBitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDRSoil(on root: SCNNode) {
        if root.childNode(withName: "htDDRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpadeBitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDRCloth(on root: SCNNode) {
        if root.childNode(withName: "htDDRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpadeBitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDRBase(on root: SCNNode) {
        if root.childNode(withName: "htDDRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpadeBitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDRShadow(on root: SCNNode) {
        if root.childNode(withName: "htDDRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpadeBitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpadeBitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
