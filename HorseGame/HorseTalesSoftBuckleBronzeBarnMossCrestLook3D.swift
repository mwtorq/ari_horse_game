import SceneKit
import UIKit

/// Soft HT SoftBuckleBronzeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBuckleBronzeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKOOBlooms(on: root)
        addKOOStems(on: root)
        addKOOLeaves(on: root)
        addKOOBees(on: root)
        addKOODew(on: root)
        addKOOGrass(on: root)
        addKOOButterfly(on: root)
        addKOOStone(on: root)
        addKOOSoil(on: root)
        addKOOCloth(on: root)
        addKOOBase(on: root)
        addKOOShadow(on: root)
        polishSoftBuckleBronzeBarnMossCrestMaterials(on: root)
    }

    private static func addKOOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKOOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOOBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBuckleBronzeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOOStems(on root: SCNNode) {
        if root.childNode(withName: "htKOOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOOStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBuckleBronzeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKOOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKOOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOOLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBuckleBronzeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKOOBees(on root: SCNNode) {
        if root.childNode(withName: "htKOOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOOBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBuckleBronzeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOODew(on root: SCNNode) {
        if root.childNode(withName: "htKOODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBuckleBronzeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKOOGrass(on root: SCNNode) {
        if root.childNode(withName: "htKOOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOOGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBuckleBronzeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKOOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKOOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOOButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBuckleBronzeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOOStone(on root: SCNNode) {
        if root.childNode(withName: "htKOOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOOStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBuckleBronzeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKOOSoil(on root: SCNNode) {
        if root.childNode(withName: "htKOOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOOSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBuckleBronzeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOOCloth(on root: SCNNode) {
        if root.childNode(withName: "htKOOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOOCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBuckleBronzeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOOBase(on root: SCNNode) {
        if root.childNode(withName: "htKOOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOOBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBuckleBronzeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOOShadow(on root: SCNNode) {
        if root.childNode(withName: "htKOOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOOShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBuckleBronzeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBuckleBronzeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
