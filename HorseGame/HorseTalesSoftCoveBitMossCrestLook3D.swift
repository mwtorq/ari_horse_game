import SceneKit
import UIKit

/// Soft HT SoftCoveBitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoveBitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDEOBlooms(on: root)
        addDEOStems(on: root)
        addDEOLeaves(on: root)
        addDEOBees(on: root)
        addDEODew(on: root)
        addDEOGrass(on: root)
        addDEOButterfly(on: root)
        addDEOStone(on: root)
        addDEOSoil(on: root)
        addDEOCloth(on: root)
        addDEOBase(on: root)
        addDEOShadow(on: root)
        polishSoftCoveBitMossCrestMaterials(on: root)
    }

    private static func addDEOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDEOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEOBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoveBitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEOStems(on root: SCNNode) {
        if root.childNode(withName: "htDEOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEOStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoveBitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDEOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDEOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEOLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoveBitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDEOBees(on root: SCNNode) {
        if root.childNode(withName: "htDEOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEOBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoveBitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEODew(on root: SCNNode) {
        if root.childNode(withName: "htDEODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoveBitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDEOGrass(on root: SCNNode) {
        if root.childNode(withName: "htDEOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEOGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoveBitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDEOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDEOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEOButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoveBitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEOStone(on root: SCNNode) {
        if root.childNode(withName: "htDEOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEOStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoveBitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDEOSoil(on root: SCNNode) {
        if root.childNode(withName: "htDEOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEOSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoveBitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEOCloth(on root: SCNNode) {
        if root.childNode(withName: "htDEOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEOCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoveBitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEOBase(on root: SCNNode) {
        if root.childNode(withName: "htDEOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEOBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoveBitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEOShadow(on root: SCNNode) {
        if root.childNode(withName: "htDEOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEOShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoveBitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoveBitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
