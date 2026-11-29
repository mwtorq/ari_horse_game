import SceneKit
import UIKit

/// Soft HT SoftMAFCleanerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMAFCleanerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEEABlooms(on: root)
        addEEAStems(on: root)
        addEEALeaves(on: root)
        addEEABees(on: root)
        addEEADew(on: root)
        addEEAGrass(on: root)
        addEEAButterfly(on: root)
        addEEAStone(on: root)
        addEEASoil(on: root)
        addEEACloth(on: root)
        addEEABase(on: root)
        addEEAShadow(on: root)
        polishSoftMAFCleanerMossCrestMaterials(on: root)
    }

    private static func addEEABlooms(on root: SCNNode) {
        if root.childNode(withName: "htEEABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEABlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softMAFCleanerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEAStems(on root: SCNNode) {
        if root.childNode(withName: "htEEAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEAStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softMAFCleanerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEEALeaves(on root: SCNNode) {
        if root.childNode(withName: "htEEALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEALeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softMAFCleanerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEEABees(on root: SCNNode) {
        if root.childNode(withName: "htEEABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEABees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softMAFCleanerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEADew(on root: SCNNode) {
        if root.childNode(withName: "htEEADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEADew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softMAFCleanerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEEAGrass(on root: SCNNode) {
        if root.childNode(withName: "htEEAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEAGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softMAFCleanerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEEAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEEAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEAButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softMAFCleanerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEAStone(on root: SCNNode) {
        if root.childNode(withName: "htEEAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEAStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softMAFCleanerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEEASoil(on root: SCNNode) {
        if root.childNode(withName: "htEEASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEASoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMAFCleanerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEACloth(on root: SCNNode) {
        if root.childNode(withName: "htEEACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEACloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMAFCleanerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEABase(on root: SCNNode) {
        if root.childNode(withName: "htEEABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEABase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMAFCleanerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEAShadow(on root: SCNNode) {
        if root.childNode(withName: "htEEAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEAShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMAFCleanerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMAFCleanerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
