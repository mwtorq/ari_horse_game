import SceneKit
import UIKit

/// Soft HT SilphiumDisk accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSilphiumDiskLook3D {

    static func applyAll(on root: SCNNode) {
        addSfdBlooms(on: root)
        addSfdStems(on: root)
        addSfdLeaves(on: root)
        addSfdBees(on: root)
        addSfdDew(on: root)
        addSfdGrass(on: root)
        addSfdButterfly(on: root)
        addSfdStone(on: root)
        addSfdSoil(on: root)
        addSfdCloth(on: root)
        addSfdBase(on: root)
        addSfdShadow(on: root)
        polishSilphiumDiskMaterials(on: root)
    }

    private static func addSfdBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSfdBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfdBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.silphiumDiskBloom(index: i)
            b.position = SCNVector3(p.x + 0.5 + Float(i % 4) * 0.12, 0.24, p.z + 0.35 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSfdStems(on root: SCNNode) {
        if root.childNode(withName: "htSfdStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfdStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.silphiumDiskStem(index: i)
            st.position = SCNVector3(p.x + 0.5 + Float(i % 4) * 0.12, 0.12, p.z + 0.35 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSfdLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSfdLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfdLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.silphiumDiskLeaf(index: i)
            l.position = SCNVector3(p.x + 0.45 + Float(i) * 0.12, 0.27, p.z + 0.3)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSfdBees(on root: SCNNode) {
        if root.childNode(withName: "htSfdBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfdBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.silphiumDiskBee(index: i)
            b.position = SCNVector3(p.x + 0.6 + Float(i) * 0.12, 0.34, p.z + 0.45)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSfdDew(on root: SCNNode) {
        if root.childNode(withName: "htSfdDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfdDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.silphiumDiskDew(index: i)
            d.position = SCNVector3(p.x + 0.55 + Float(i) * 0.08, 0.13, p.z + 0.4)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSfdGrass(on root: SCNNode) {
        if root.childNode(withName: "htSfdGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfdGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.silphiumDiskGrass(index: i)
            g.position = SCNVector3(p.x + 0.4 + Float(i) * 0.1, 0.26, p.z + 0.25)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSfdButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSfdButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfdButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.silphiumDiskButterfly(index: i)
            b.position = SCNVector3(p.x + 0.65 + Float(i) * 0.2, 0.4, p.z + 0.5)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSfdStone(on root: SCNNode) {
        if root.childNode(withName: "htSfdStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfdStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.silphiumDiskStone(index: i)
            st.position = SCNVector3(p.x + 0.35 + Float(i) * 0.18, 0.05, p.z + 0.5)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSfdSoil(on root: SCNNode) {
        if root.childNode(withName: "htSfdSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfdSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let so = GeometryKit3D.silphiumDiskSoil()
        so.position = SCNVector3(p.x + 0.65, 0.03, p.z + 0.4)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addSfdCloth(on root: SCNNode) {
        if root.childNode(withName: "htSfdCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfdCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let c = GeometryKit3D.silphiumDiskCloth()
        c.position = SCNVector3(p.x + 0.65, 0.04, p.z + 0.4)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addSfdBase(on root: SCNNode) {
        if root.childNode(withName: "htSfdBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfdBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let b = GeometryKit3D.silphiumDiskBase()
        b.position = SCNVector3(p.x + 0.65, 0.01, p.z + 0.4)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addSfdShadow(on root: SCNNode) {
        if root.childNode(withName: "htSfdShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfdShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let sh = GeometryKit3D.silphiumDiskShadow()
        sh.position = SCNVector3(p.x + 0.65, 0.005, p.z + 0.4)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishSilphiumDiskMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
