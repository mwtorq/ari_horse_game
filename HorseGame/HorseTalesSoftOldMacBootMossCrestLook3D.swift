import SceneKit
import UIKit

/// Soft HT SoftOldMacBootMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOldMacBootMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCHOBlooms(on: root)
        addCHOStems(on: root)
        addCHOLeaves(on: root)
        addCHOBees(on: root)
        addCHODew(on: root)
        addCHOGrass(on: root)
        addCHOButterfly(on: root)
        addCHOStone(on: root)
        addCHOSoil(on: root)
        addCHOCloth(on: root)
        addCHOBase(on: root)
        addCHOShadow(on: root)
        polishSoftOldMacBootMossCrestMaterials(on: root)
    }

    private static func addCHOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCHOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHOBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softOldMacBootMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHOStems(on root: SCNNode) {
        if root.childNode(withName: "htCHOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHOStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softOldMacBootMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCHOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHOLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softOldMacBootMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCHOBees(on root: SCNNode) {
        if root.childNode(withName: "htCHOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHOBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softOldMacBootMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHODew(on root: SCNNode) {
        if root.childNode(withName: "htCHODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHODew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softOldMacBootMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCHOGrass(on root: SCNNode) {
        if root.childNode(withName: "htCHOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHOGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softOldMacBootMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCHOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCHOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHOButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softOldMacBootMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHOStone(on root: SCNNode) {
        if root.childNode(withName: "htCHOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHOStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softOldMacBootMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHOSoil(on root: SCNNode) {
        if root.childNode(withName: "htCHOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHOSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softOldMacBootMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHOCloth(on root: SCNNode) {
        if root.childNode(withName: "htCHOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHOCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softOldMacBootMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHOBase(on root: SCNNode) {
        if root.childNode(withName: "htCHOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHOBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softOldMacBootMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHOShadow(on root: SCNNode) {
        if root.childNode(withName: "htCHOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHOShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softOldMacBootMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOldMacBootMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
