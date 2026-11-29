import SceneKit
import UIKit

/// Soft HT SoftFordMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFordMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYbiBlooms(on: root)
        addYbiStems(on: root)
        addYbiLeaves(on: root)
        addYbiBees(on: root)
        addYbiDew(on: root)
        addYbiGrass(on: root)
        addYbiButterfly(on: root)
        addYbiStone(on: root)
        addYbiSoil(on: root)
        addYbiCloth(on: root)
        addYbiBase(on: root)
        addYbiShadow(on: root)
        polishSoftFordMossCrestMaterials(on: root)
    }

    private static func addYbiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYbiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbiBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFordMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYbiStems(on root: SCNNode) {
        if root.childNode(withName: "htYbiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbiStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFordMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYbiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYbiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbiLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFordMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYbiBees(on root: SCNNode) {
        if root.childNode(withName: "htYbiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbiBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFordMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYbiDew(on root: SCNNode) {
        if root.childNode(withName: "htYbiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbiDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFordMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYbiGrass(on root: SCNNode) {
        if root.childNode(withName: "htYbiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbiGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFordMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYbiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYbiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbiButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFordMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYbiStone(on root: SCNNode) {
        if root.childNode(withName: "htYbiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbiStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFordMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYbiSoil(on root: SCNNode) {
        if root.childNode(withName: "htYbiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbiSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFordMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYbiCloth(on root: SCNNode) {
        if root.childNode(withName: "htYbiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbiCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFordMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYbiBase(on root: SCNNode) {
        if root.childNode(withName: "htYbiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbiBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFordMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYbiShadow(on root: SCNNode) {
        if root.childNode(withName: "htYbiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYbiShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFordMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFordMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
