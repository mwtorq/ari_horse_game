import SceneKit
import UIKit

/// Soft HT SoftRosaRugosaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRosaRugosaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOleBlooms(on: root)
        addOleStems(on: root)
        addOleLeaves(on: root)
        addOleBees(on: root)
        addOleDew(on: root)
        addOleGrass(on: root)
        addOleButterfly(on: root)
        addOleStone(on: root)
        addOleSoil(on: root)
        addOleCloth(on: root)
        addOleBase(on: root)
        addOleShadow(on: root)
        polishSoftRosaRugosaMossCrestMaterials(on: root)
    }

    private static func addOleBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOleBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOleBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRosaRugosaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOleStems(on root: SCNNode) {
        if root.childNode(withName: "htOleStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOleStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRosaRugosaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOleLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOleLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOleLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRosaRugosaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOleBees(on root: SCNNode) {
        if root.childNode(withName: "htOleBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOleBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRosaRugosaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOleDew(on root: SCNNode) {
        if root.childNode(withName: "htOleDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOleDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRosaRugosaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOleGrass(on root: SCNNode) {
        if root.childNode(withName: "htOleGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOleGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRosaRugosaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOleButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOleButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOleButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRosaRugosaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOleStone(on root: SCNNode) {
        if root.childNode(withName: "htOleStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOleStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRosaRugosaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOleSoil(on root: SCNNode) {
        if root.childNode(withName: "htOleSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOleSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRosaRugosaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOleCloth(on root: SCNNode) {
        if root.childNode(withName: "htOleCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOleCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRosaRugosaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOleBase(on root: SCNNode) {
        if root.childNode(withName: "htOleBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOleBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRosaRugosaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOleShadow(on root: SCNNode) {
        if root.childNode(withName: "htOleShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOleShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRosaRugosaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRosaRugosaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
