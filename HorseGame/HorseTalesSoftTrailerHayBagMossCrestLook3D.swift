import SceneKit
import UIKit

/// Soft HT SoftTrailerHayBagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrailerHayBagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFUOBlooms(on: root)
        addFUOStems(on: root)
        addFUOLeaves(on: root)
        addFUOBees(on: root)
        addFUODew(on: root)
        addFUOGrass(on: root)
        addFUOButterfly(on: root)
        addFUOStone(on: root)
        addFUOSoil(on: root)
        addFUOCloth(on: root)
        addFUOBase(on: root)
        addFUOShadow(on: root)
        polishSoftTrailerHayBagMossCrestMaterials(on: root)
    }

    private static func addFUOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFUOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrailerHayBagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUOStems(on root: SCNNode) {
        if root.childNode(withName: "htFUOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrailerHayBagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFUOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrailerHayBagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFUOBees(on root: SCNNode) {
        if root.childNode(withName: "htFUOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrailerHayBagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUODew(on root: SCNNode) {
        if root.childNode(withName: "htFUODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrailerHayBagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFUOGrass(on root: SCNNode) {
        if root.childNode(withName: "htFUOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrailerHayBagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFUOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFUOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrailerHayBagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUOStone(on root: SCNNode) {
        if root.childNode(withName: "htFUOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrailerHayBagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUOSoil(on root: SCNNode) {
        if root.childNode(withName: "htFUOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrailerHayBagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUOCloth(on root: SCNNode) {
        if root.childNode(withName: "htFUOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrailerHayBagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUOBase(on root: SCNNode) {
        if root.childNode(withName: "htFUOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrailerHayBagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUOShadow(on root: SCNNode) {
        if root.childNode(withName: "htFUOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrailerHayBagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrailerHayBagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
