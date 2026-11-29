import SceneKit
import UIKit

/// Soft HT SoftBittersweetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBittersweetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSlzBlooms(on: root)
        addSlzStems(on: root)
        addSlzLeaves(on: root)
        addSlzBees(on: root)
        addSlzDew(on: root)
        addSlzGrass(on: root)
        addSlzButterfly(on: root)
        addSlzStone(on: root)
        addSlzSoil(on: root)
        addSlzCloth(on: root)
        addSlzBase(on: root)
        addSlzShadow(on: root)
        polishSoftBittersweetMossCrestMaterials(on: root)
    }

    private static func addSlzBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSlzBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlzBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBittersweetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSlzStems(on root: SCNNode) {
        if root.childNode(withName: "htSlzStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlzStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBittersweetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSlzLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSlzLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlzLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBittersweetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSlzBees(on root: SCNNode) {
        if root.childNode(withName: "htSlzBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlzBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBittersweetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSlzDew(on root: SCNNode) {
        if root.childNode(withName: "htSlzDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlzDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBittersweetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSlzGrass(on root: SCNNode) {
        if root.childNode(withName: "htSlzGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlzGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBittersweetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSlzButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSlzButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlzButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBittersweetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSlzStone(on root: SCNNode) {
        if root.childNode(withName: "htSlzStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlzStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBittersweetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSlzSoil(on root: SCNNode) {
        if root.childNode(withName: "htSlzSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlzSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBittersweetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSlzCloth(on root: SCNNode) {
        if root.childNode(withName: "htSlzCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlzCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBittersweetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSlzBase(on root: SCNNode) {
        if root.childNode(withName: "htSlzBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlzBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBittersweetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSlzShadow(on root: SCNNode) {
        if root.childNode(withName: "htSlzShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlzShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBittersweetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBittersweetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
