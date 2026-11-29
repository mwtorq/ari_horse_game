import SceneKit
import UIKit

/// Soft HT SoftShoeRackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShoeRackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJiaBlooms(on: root)
        addJiaStems(on: root)
        addJiaLeaves(on: root)
        addJiaBees(on: root)
        addJiaDew(on: root)
        addJiaGrass(on: root)
        addJiaButterfly(on: root)
        addJiaStone(on: root)
        addJiaSoil(on: root)
        addJiaCloth(on: root)
        addJiaBase(on: root)
        addJiaShadow(on: root)
        polishSoftShoeRackMossCrestMaterials(on: root)
    }

    private static func addJiaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJiaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJiaBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softShoeRackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJiaStems(on root: SCNNode) {
        if root.childNode(withName: "htJiaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJiaStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softShoeRackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJiaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJiaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJiaLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softShoeRackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJiaBees(on root: SCNNode) {
        if root.childNode(withName: "htJiaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJiaBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softShoeRackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJiaDew(on root: SCNNode) {
        if root.childNode(withName: "htJiaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJiaDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softShoeRackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJiaGrass(on root: SCNNode) {
        if root.childNode(withName: "htJiaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJiaGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softShoeRackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJiaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJiaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJiaButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softShoeRackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJiaStone(on root: SCNNode) {
        if root.childNode(withName: "htJiaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJiaStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softShoeRackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJiaSoil(on root: SCNNode) {
        if root.childNode(withName: "htJiaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJiaSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShoeRackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJiaCloth(on root: SCNNode) {
        if root.childNode(withName: "htJiaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJiaCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShoeRackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJiaBase(on root: SCNNode) {
        if root.childNode(withName: "htJiaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJiaBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShoeRackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJiaShadow(on root: SCNNode) {
        if root.childNode(withName: "htJiaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJiaShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShoeRackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShoeRackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
