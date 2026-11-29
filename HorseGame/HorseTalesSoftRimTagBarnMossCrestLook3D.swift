import SceneKit
import UIKit

/// Soft HT SoftRimTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRimTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKHOBlooms(on: root)
        addKHOStems(on: root)
        addKHOLeaves(on: root)
        addKHOBees(on: root)
        addKHODew(on: root)
        addKHOGrass(on: root)
        addKHOButterfly(on: root)
        addKHOStone(on: root)
        addKHOSoil(on: root)
        addKHOCloth(on: root)
        addKHOBase(on: root)
        addKHOShadow(on: root)
        polishSoftRimTagBarnMossCrestMaterials(on: root)
    }

    private static func addKHOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKHOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHOBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRimTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHOStems(on root: SCNNode) {
        if root.childNode(withName: "htKHOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHOStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRimTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKHOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHOLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRimTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKHOBees(on root: SCNNode) {
        if root.childNode(withName: "htKHOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHOBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRimTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHODew(on root: SCNNode) {
        if root.childNode(withName: "htKHODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRimTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKHOGrass(on root: SCNNode) {
        if root.childNode(withName: "htKHOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHOGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRimTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKHOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKHOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHOButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRimTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHOStone(on root: SCNNode) {
        if root.childNode(withName: "htKHOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHOStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRimTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHOSoil(on root: SCNNode) {
        if root.childNode(withName: "htKHOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHOSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRimTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHOCloth(on root: SCNNode) {
        if root.childNode(withName: "htKHOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHOCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRimTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHOBase(on root: SCNNode) {
        if root.childNode(withName: "htKHOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHOBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRimTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHOShadow(on root: SCNNode) {
        if root.childNode(withName: "htKHOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHOShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRimTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRimTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
