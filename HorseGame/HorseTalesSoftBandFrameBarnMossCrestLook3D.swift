import SceneKit
import UIKit

/// Soft HT SoftBandFrameBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBandFrameBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKNABlooms(on: root)
        addKNAStems(on: root)
        addKNALeaves(on: root)
        addKNABees(on: root)
        addKNADew(on: root)
        addKNAGrass(on: root)
        addKNAButterfly(on: root)
        addKNAStone(on: root)
        addKNASoil(on: root)
        addKNACloth(on: root)
        addKNABase(on: root)
        addKNAShadow(on: root)
        polishSoftBandFrameBarnMossCrestMaterials(on: root)
    }

    private static func addKNABlooms(on root: SCNNode) {
        if root.childNode(withName: "htKNABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBandFrameBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNAStems(on root: SCNNode) {
        if root.childNode(withName: "htKNAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBandFrameBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNALeaves(on root: SCNNode) {
        if root.childNode(withName: "htKNALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBandFrameBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKNABees(on root: SCNNode) {
        if root.childNode(withName: "htKNABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBandFrameBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNADew(on root: SCNNode) {
        if root.childNode(withName: "htKNADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBandFrameBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKNAGrass(on root: SCNNode) {
        if root.childNode(withName: "htKNAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBandFrameBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKNAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKNAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBandFrameBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNAStone(on root: SCNNode) {
        if root.childNode(withName: "htKNAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBandFrameBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNASoil(on root: SCNNode) {
        if root.childNode(withName: "htKNASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBandFrameBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNACloth(on root: SCNNode) {
        if root.childNode(withName: "htKNACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBandFrameBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNABase(on root: SCNNode) {
        if root.childNode(withName: "htKNABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBandFrameBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNAShadow(on root: SCNNode) {
        if root.childNode(withName: "htKNAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBandFrameBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBandFrameBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
