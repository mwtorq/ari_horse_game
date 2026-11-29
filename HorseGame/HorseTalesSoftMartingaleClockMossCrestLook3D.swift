import SceneKit
import UIKit

/// Soft HT SoftMartingaleClockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMartingaleClockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHYIBlooms(on: root)
        addHYIStems(on: root)
        addHYILeaves(on: root)
        addHYIBees(on: root)
        addHYIDew(on: root)
        addHYIGrass(on: root)
        addHYIButterfly(on: root)
        addHYIStone(on: root)
        addHYISoil(on: root)
        addHYICloth(on: root)
        addHYIBase(on: root)
        addHYIShadow(on: root)
        polishSoftMartingaleClockMossCrestMaterials(on: root)
    }

    private static func addHYIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHYIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMartingaleClockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYIStems(on root: SCNNode) {
        if root.childNode(withName: "htHYIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMartingaleClockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYILeaves(on root: SCNNode) {
        if root.childNode(withName: "htHYILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMartingaleClockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHYIBees(on root: SCNNode) {
        if root.childNode(withName: "htHYIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMartingaleClockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYIDew(on root: SCNNode) {
        if root.childNode(withName: "htHYIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMartingaleClockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHYIGrass(on root: SCNNode) {
        if root.childNode(withName: "htHYIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMartingaleClockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHYIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHYIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMartingaleClockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYIStone(on root: SCNNode) {
        if root.childNode(withName: "htHYIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMartingaleClockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYISoil(on root: SCNNode) {
        if root.childNode(withName: "htHYISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMartingaleClockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYICloth(on root: SCNNode) {
        if root.childNode(withName: "htHYICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMartingaleClockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYIBase(on root: SCNNode) {
        if root.childNode(withName: "htHYIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMartingaleClockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYIShadow(on root: SCNNode) {
        if root.childNode(withName: "htHYIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMartingaleClockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMartingaleClockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
