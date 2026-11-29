import SceneKit
import UIKit

/// Soft HT SoftRaccoonPrintMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRaccoonPrintMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSiqBlooms(on: root)
        addSiqStems(on: root)
        addSiqLeaves(on: root)
        addSiqBees(on: root)
        addSiqDew(on: root)
        addSiqGrass(on: root)
        addSiqButterfly(on: root)
        addSiqStone(on: root)
        addSiqSoil(on: root)
        addSiqCloth(on: root)
        addSiqBase(on: root)
        addSiqShadow(on: root)
        polishSoftRaccoonPrintMossCrestMaterials(on: root)
    }

    private static func addSiqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSiqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSiqBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRaccoonPrintMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSiqStems(on root: SCNNode) {
        if root.childNode(withName: "htSiqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSiqStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRaccoonPrintMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSiqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSiqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSiqLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRaccoonPrintMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSiqBees(on root: SCNNode) {
        if root.childNode(withName: "htSiqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSiqBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRaccoonPrintMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSiqDew(on root: SCNNode) {
        if root.childNode(withName: "htSiqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSiqDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRaccoonPrintMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSiqGrass(on root: SCNNode) {
        if root.childNode(withName: "htSiqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSiqGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRaccoonPrintMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSiqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSiqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSiqButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRaccoonPrintMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSiqStone(on root: SCNNode) {
        if root.childNode(withName: "htSiqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSiqStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRaccoonPrintMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSiqSoil(on root: SCNNode) {
        if root.childNode(withName: "htSiqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSiqSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRaccoonPrintMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSiqCloth(on root: SCNNode) {
        if root.childNode(withName: "htSiqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSiqCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRaccoonPrintMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSiqBase(on root: SCNNode) {
        if root.childNode(withName: "htSiqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSiqBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRaccoonPrintMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSiqShadow(on root: SCNNode) {
        if root.childNode(withName: "htSiqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSiqShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRaccoonPrintMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRaccoonPrintMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
