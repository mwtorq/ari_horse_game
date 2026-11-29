import SceneKit
import UIKit

/// Soft HT SoftJamJarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJamJarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDUOBlooms(on: root)
        addDUOStems(on: root)
        addDUOLeaves(on: root)
        addDUOBees(on: root)
        addDUODew(on: root)
        addDUOGrass(on: root)
        addDUOButterfly(on: root)
        addDUOStone(on: root)
        addDUOSoil(on: root)
        addDUOCloth(on: root)
        addDUOBase(on: root)
        addDUOShadow(on: root)
        polishSoftJamJarMossCrestMaterials(on: root)
    }

    private static func addDUOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDUOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUOBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softJamJarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUOStems(on root: SCNNode) {
        if root.childNode(withName: "htDUOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUOStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softJamJarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDUOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDUOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUOLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softJamJarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDUOBees(on root: SCNNode) {
        if root.childNode(withName: "htDUOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUOBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softJamJarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUODew(on root: SCNNode) {
        if root.childNode(withName: "htDUODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softJamJarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDUOGrass(on root: SCNNode) {
        if root.childNode(withName: "htDUOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUOGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softJamJarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDUOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDUOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUOButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softJamJarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUOStone(on root: SCNNode) {
        if root.childNode(withName: "htDUOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUOStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softJamJarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDUOSoil(on root: SCNNode) {
        if root.childNode(withName: "htDUOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUOSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJamJarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUOCloth(on root: SCNNode) {
        if root.childNode(withName: "htDUOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUOCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJamJarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUOBase(on root: SCNNode) {
        if root.childNode(withName: "htDUOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUOBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJamJarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUOShadow(on root: SCNNode) {
        if root.childNode(withName: "htDUOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUOShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJamJarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJamJarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
