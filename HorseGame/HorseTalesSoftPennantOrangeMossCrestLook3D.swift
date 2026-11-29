import SceneKit
import UIKit

/// Soft HT SoftPennantOrangeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPennantOrangeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIVFBlooms(on: root)
        addIVFStems(on: root)
        addIVFLeaves(on: root)
        addIVFBees(on: root)
        addIVFDew(on: root)
        addIVFGrass(on: root)
        addIVFButterfly(on: root)
        addIVFStone(on: root)
        addIVFSoil(on: root)
        addIVFCloth(on: root)
        addIVFBase(on: root)
        addIVFShadow(on: root)
        polishSoftPennantOrangeMossCrestMaterials(on: root)
    }

    private static func addIVFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIVFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVFBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softPennantOrangeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVFStems(on root: SCNNode) {
        if root.childNode(withName: "htIVFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVFStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softPennantOrangeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIVFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVFLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softPennantOrangeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIVFBees(on root: SCNNode) {
        if root.childNode(withName: "htIVFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVFBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softPennantOrangeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVFDew(on root: SCNNode) {
        if root.childNode(withName: "htIVFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVFDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softPennantOrangeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIVFGrass(on root: SCNNode) {
        if root.childNode(withName: "htIVFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVFGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softPennantOrangeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIVFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIVFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVFButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softPennantOrangeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVFStone(on root: SCNNode) {
        if root.childNode(withName: "htIVFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVFStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softPennantOrangeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVFSoil(on root: SCNNode) {
        if root.childNode(withName: "htIVFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVFSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPennantOrangeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVFCloth(on root: SCNNode) {
        if root.childNode(withName: "htIVFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVFCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPennantOrangeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVFBase(on root: SCNNode) {
        if root.childNode(withName: "htIVFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVFBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPennantOrangeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVFShadow(on root: SCNNode) {
        if root.childNode(withName: "htIVFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVFShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPennantOrangeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPennantOrangeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
