import SceneKit
import UIKit

/// Soft HT SoftPicketPinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPicketPinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCNSBlooms(on: root)
        addCNSStems(on: root)
        addCNSLeaves(on: root)
        addCNSBees(on: root)
        addCNSDew(on: root)
        addCNSGrass(on: root)
        addCNSButterfly(on: root)
        addCNSStone(on: root)
        addCNSSoil(on: root)
        addCNSCloth(on: root)
        addCNSBase(on: root)
        addCNSShadow(on: root)
        polishSoftPicketPinMossCrestMaterials(on: root)
    }

    private static func addCNSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCNSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNSBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPicketPinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNSStems(on root: SCNNode) {
        if root.childNode(withName: "htCNSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNSStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPicketPinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCNSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNSLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPicketPinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCNSBees(on root: SCNNode) {
        if root.childNode(withName: "htCNSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNSBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPicketPinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNSDew(on root: SCNNode) {
        if root.childNode(withName: "htCNSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNSDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPicketPinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCNSGrass(on root: SCNNode) {
        if root.childNode(withName: "htCNSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNSGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPicketPinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCNSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCNSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNSButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPicketPinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNSStone(on root: SCNNode) {
        if root.childNode(withName: "htCNSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNSStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPicketPinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNSSoil(on root: SCNNode) {
        if root.childNode(withName: "htCNSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNSSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPicketPinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNSCloth(on root: SCNNode) {
        if root.childNode(withName: "htCNSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNSCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPicketPinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNSBase(on root: SCNNode) {
        if root.childNode(withName: "htCNSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNSBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPicketPinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNSShadow(on root: SCNNode) {
        if root.childNode(withName: "htCNSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNSShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPicketPinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPicketPinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
