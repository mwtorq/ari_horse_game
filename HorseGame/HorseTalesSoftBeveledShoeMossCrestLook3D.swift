import SceneKit
import UIKit

/// Soft HT SoftBeveledShoeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBeveledShoeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCGOBlooms(on: root)
        addCGOStems(on: root)
        addCGOLeaves(on: root)
        addCGOBees(on: root)
        addCGODew(on: root)
        addCGOGrass(on: root)
        addCGOButterfly(on: root)
        addCGOStone(on: root)
        addCGOSoil(on: root)
        addCGOCloth(on: root)
        addCGOBase(on: root)
        addCGOShadow(on: root)
        polishSoftBeveledShoeMossCrestMaterials(on: root)
    }

    private static func addCGOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCGOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGOBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBeveledShoeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGOStems(on root: SCNNode) {
        if root.childNode(withName: "htCGOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGOStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBeveledShoeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCGOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGOLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBeveledShoeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCGOBees(on root: SCNNode) {
        if root.childNode(withName: "htCGOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGOBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBeveledShoeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGODew(on root: SCNNode) {
        if root.childNode(withName: "htCGODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBeveledShoeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCGOGrass(on root: SCNNode) {
        if root.childNode(withName: "htCGOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGOGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBeveledShoeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCGOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCGOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGOButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBeveledShoeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGOStone(on root: SCNNode) {
        if root.childNode(withName: "htCGOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGOStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBeveledShoeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGOSoil(on root: SCNNode) {
        if root.childNode(withName: "htCGOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGOSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBeveledShoeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGOCloth(on root: SCNNode) {
        if root.childNode(withName: "htCGOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGOCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBeveledShoeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGOBase(on root: SCNNode) {
        if root.childNode(withName: "htCGOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGOBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBeveledShoeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGOShadow(on root: SCNNode) {
        if root.childNode(withName: "htCGOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGOShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBeveledShoeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBeveledShoeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
